import SwiftUI
import Combine

final class ImageGalleryViewModel: ObservableObject {
    
    enum State {
        case initial
        case loading
        case loaded(content: [Photo])
        case failed(error: Error)
    }
    
    @Published var state: State
    @Published var query: String
    
    let container: DIContainer
    private var cancelBag = Set<AnyCancellable>()
    private var isFetching: Bool
    private var pageIndex: Int
    
    init(container: DIContainer) {
        self.container = container
        self.state = .initial
        self.query = ""
        self.pageIndex = 0
        self.isFetching = false
    }
    
    func search() {
        cancelBag.removeAll()
        pageIndex = 1
        state = .loading
        requestImageSearch()
    }
    
    func photoDidAppear(photo: Photo) {
        guard case let .loaded(content) = state, !isFetching, content.suffix(10).contains(photo) else {
            return
        }
        
        pageIndex += 1
        requestImageSearch()
    }
    
    private func requestImageSearch() {
        isFetching = true
        container.provider.search(query: query, page: pageIndex)
            .map { $0.photos }
            .sink(
                receiveCompletion: { [weak self] value in
                    self?.isFetching = false
                    switch value {
                        case let .failure(error):
                            if case .loading = self?.state {
                                self?.state = .failed(error: error)
                        }
                        default: break
                    }
                },
                receiveValue: receiveValue)
            .store(in: &cancelBag)
    }
    
    private func receiveValue(photos: [Photo]) {
        isFetching = false
        if case let .loaded(content) = state {
            state = .loaded(content: content + photos)
        } else {
            state = .loaded(content: photos)
        }
    }
}
