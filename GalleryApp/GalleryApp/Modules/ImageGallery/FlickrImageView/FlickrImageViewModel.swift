import SwiftUI
import Combine

final class FlickrImageViewModel: ObservableObject {
    
    @Published var image: UIImage?
    
    let container: DIContainer
    private let photoID: String
    private let loader: ImageLoader
    
    private var urlCache: URLCache
    private var cancelBag = Set<AnyCancellable>()
    
    init(container: DIContainer, photoID: String) {
        self.container = container
        self.photoID = photoID
        self.loader = ImageLoader(cache: container.imageCache)
        self.urlCache = container.urlCache
    }
    
    func observe() {
        loader.$image
            .assign(to: \.image, on: self)
            .store(in: &cancelBag)
        
        if let url = container.urlCache[photoID] {
            return loader.load(url: url)
        }
        
        container.provider.getImageURL(for: photoID)
            .sink(
                receiveCompletion: { [weak self] value in
                    switch value {
                        case .failure(_):
                            self?.image = UIImage()
                        default: break
                    }
                },
                receiveValue: { [weak self] in
                    guard let self = self else { return }
                    let url = $0.url
                    self.urlCache[self.photoID] = url
                    self.loader.load(url: url)
            })
            .store(in: &cancelBag)
    }
    
    func cancel() {
        loader.cancel()
    }
    
}
