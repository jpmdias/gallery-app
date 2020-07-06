import SwiftUI
import Combine

struct DIContainer: EnvironmentKey {

    let provider: FlickrProvider
    let imageCache: ImageCache
    let urlCache: URLCache

    static var defaultValue: DIContainer { Self.stub }

    static var stub: DIContainer {
        // TODO: Stub Provider
        let provider = ServiceManager(session: .shared)
        return DIContainer(
            provider: provider,
            imageCache: ImageCache(),
            urlCache: URLCache()
        )
    }
}
