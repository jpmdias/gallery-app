import SwiftUI
import Combine

struct DIContainer: EnvironmentKey {

    let provider: FlickrProvider
    let imageCache: ImageCache
    let urlCache: URLCache

    static var defaultValue: DIContainer { Self.stub }

    static var stub: DIContainer {
        DIContainer(
            provider: FlickrProviderStub(),
            imageCache: ImageCache(),
            urlCache: URLCache()
        )
    }
}
