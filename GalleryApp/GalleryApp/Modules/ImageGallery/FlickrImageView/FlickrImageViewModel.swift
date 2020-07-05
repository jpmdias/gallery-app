import SwiftUI
import Combine

final class FlickrImageViewModel: ObservableObject {

    @Published var image: UIImage?

    let container: DIContainer
    private let photoID: String
    private let loader: ImageLoader

    private var cancelBag = Set<AnyCancellable>()

    init(container: DIContainer, photoID: String) {
        self.container = container
        self.photoID = photoID
        self.loader = ImageLoader(cache: container.imageCache)
    }

    func observe() {
        container.provider.getImageURL(for: photoID)
            .sink(
                receiveCompletion: { _ in },
                receiveValue: { [weak self] in
                    self?.loader.load(url: $0.url)
            })
            .store(in: &cancelBag)

        loader.$image
            .assign(to: \.image, on: self)
            .store(in: &cancelBag)
    }

    func cancel() {
        loader.cancel()
    }
}
