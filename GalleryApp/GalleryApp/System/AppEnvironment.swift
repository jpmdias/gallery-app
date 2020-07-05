import Foundation

struct AppEnvironment {
    let container: DIContainer

    static func build() -> AppEnvironment {
        let session = makeURLSession()
        let provider = ServiceManager(session: session)
        let imageCache = ImageCache()
        let container = DIContainer(provider: provider, imageCache: imageCache)
        return AppEnvironment(container: container)
    }

    private static func makeURLSession() -> URLSession {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 60
        configuration.timeoutIntervalForResource = 120
        configuration.waitsForConnectivity = true
        configuration.requestCachePolicy = .returnCacheDataElseLoad
        configuration.urlCache = .shared
        return URLSession(configuration: configuration)
    }
}
