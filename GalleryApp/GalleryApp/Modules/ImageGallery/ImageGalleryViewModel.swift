import SwiftUI
import Combine

final class ImageGalleryViewModel: ObservableObject {

    enum State {
        case initial
        case loading
        case loaded(content: [String])
        case failed(error: Error)
    }

    @Published var state: State
    @Published var query: String

    let container: DIContainer
    private var cancelBag = Set<AnyCancellable>()

    init(container: DIContainer) {
        self.container = container
        self.state = .initial
        self.query = ""
    }

    func search() {
        cancelBag.removeAll()

        state = .loading

        container.provider.search(query: query, page: 1)
            .map { $0.photos.map(\.id) }
            .sink(
                receiveCompletion: { _ in },
                receiveValue: { [weak self] in self?.state = .loaded(content: $0) })
            .store(in: &cancelBag)
    }
}
