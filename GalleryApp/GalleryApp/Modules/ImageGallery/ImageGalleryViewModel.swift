import SwiftUI
import Combine

final class ImageGalleryViewModel: ObservableObject {

    enum State {
        case initial
        case loading
        case loaded(content: [URL])
        case failed(error: Error)
    }

    @Published var state: State
    @Published var query: String

    let imageCache: ImageCache
    private let provider: FlickrProvider
    private var cancelBag = Set<AnyCancellable>()

    init(provider: FlickrProvider, imageCache: ImageCache) {
        self.provider = provider
        self.imageCache = imageCache
        self.state = .initial
        self.query = ""
    }

    func search() {
        cancelBag.removeAll()

        state = .loading

        provider.search(query: query, page: 1)
            .map { $0.photos.map(\.id) }
            .map { $0.map(self.provider.getImageURL) }
            .sink(
                receiveCompletion: { _ in },
                receiveValue: receivedValue)
            .store(in: &cancelBag)
    }

    private func receivedValue(urls: [AnyPublisher<FlickrImageResponse, Error>]) {
        urls.zip
            .map { $0.map(\.url)}
            .sink(
                receiveCompletion: { _ in },
                receiveValue: { [weak self] in self?.state = .loaded(content: $0) })
            .store(in: &cancelBag)
    }
}
