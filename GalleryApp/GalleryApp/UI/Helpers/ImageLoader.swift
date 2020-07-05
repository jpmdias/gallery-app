import Combine
import UIKit

final class ImageLoader: ObservableObject {

    @Published var image: UIImage?

    private let url: URL

    private var isLoading: Bool
    private var cache: ImageCache?
    private var cancelBag = Set<AnyCancellable>()

    private static let queue = DispatchQueue(label: "image-queue")

    init(url: URL, cache: ImageCache? = nil) {
        self.url = url
        self.cache = cache
        self.isLoading = false
    }

    func load() {
        guard !isLoading else { return }

        if let image = cache?[url] {
            self.image = image
            return
        }

        URLSession.shared.dataTaskPublisher(for: url)
            .map { UIImage(data: $0.data) }
            .replaceError(with: nil)
            .handleEvents(
                receiveSubscription: onStart,
                receiveOutput: cache,
                receiveCompletion: { [weak self] _ in self?.onFinish() },
                receiveCancel: onFinish)
            .subscribe(on: Self.queue)
            .receive(on: DispatchQueue.main)
            .assign(to: \.image, on: self)
            .store(in: &cancelBag)
    }

    func cancel() {
        cancelBag.removeAll()
    }

    private func onStart(_ subscription: Subscription) {
        isLoading = true
    }

    private func onFinish() {
        isLoading = false
    }

    private func cache(_ image: UIImage?) {
        image.map { cache?[url] = $0 }
    }
}

struct ImageCache {

    private let cache = NSCache<NSURL, UIImage>()

    subscript(_ key: URL) -> UIImage? {
        get { cache.object(forKey: key as NSURL) }
        set {
            newValue
                .map { cache.setObject($0, forKey: key as NSURL) }
                ?? cache.removeObject(forKey: key as NSURL)
        }
    }
}
