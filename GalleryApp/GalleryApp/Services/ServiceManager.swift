import Foundation
import Combine

typealias Parameters = [String: String]

enum APIError: Error {
    case badResponse
    case error(Error)
    case invalidURL
}

final class ServiceManager {

    private let jsonDecoder: JSONDecoder
    private let session: URLSession
    private let baseURL: String
    private let apiKey: String

    init(session: URLSession) {
        guard
            let path = Bundle.main.path(forResource: "APIConfiguration", ofType: "plist"),
            let data = NSDictionary(contentsOfFile: path) as? [String : String],
            let baseURL = data["BASE_URL"],
            let apiKey = data["API_KEY"]
        else { fatalError("Missing configuration file APIConfiguration.plist or content mismatch.") }

        self.session = session
        self.baseURL = baseURL
        self.apiKey = apiKey
        self.jsonDecoder = JSONDecoder()
    }

    func get<T: Decodable>(path: String, params: Parameters = [:]) -> AnyPublisher<T, Error> {
        guard let url = self.generateURL(path, with: params) else {
            return Fail(error: APIError.invalidURL).eraseToAnyPublisher()
        }

        return session
            .dataTaskPublisher(for: url)
            .retry(3)
            .tryMap { output in
                guard
                    let httpResponse = output.response as? HTTPURLResponse,
                    200...300 ~= httpResponse.statusCode
                else { throw APIError.badResponse }
                return output.data
            }
            .decode(type: T.self, decoder: jsonDecoder)
            .catch { error -> Fail<T, Error> in
                #if DEBUG
                switch error {
                case let DecodingError.typeMismatch(type, context):
                    print("Type '\(type)' mismatch:", context.debugDescription)
                    print("codingPath:", context.codingPath)
                default:
                    print(error.localizedDescription)
                }
                #endif
                return Fail(error: APIError.error(error))
            }
            .print("GET")
            .subscribe(on: DispatchQueue.global())
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }

    private func generateURL(_ path: String, with query: Parameters) -> URL? {
        var queryItems: [URLQueryItem] = query.map { URLQueryItem(name: $0.key, value: $0.value) }
        queryItems.append(URLQueryItem(name: "api_key", value: apiKey))
        queryItems.append(URLQueryItem(name: "format", value: "json"))
        queryItems.append(URLQueryItem(name: "nojsoncallback", value: "1"))

        guard var urlComponents = URLComponents(string: baseURL + path) else {
            return nil
        }

        urlComponents.queryItems = queryItems
        return urlComponents.url
    }

}
