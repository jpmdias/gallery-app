import Combine

struct FlickrProviderStub: FlickrProvider {
    func search(query: String, page: Int = 1) -> AnyPublisher<FlickrSearchResponse, Error> {
        Just(FlickrSearchResponse.stub(resourceName: "search-results"))
            .mapError { _ in APIError.badResponse }
            .eraseToAnyPublisher()
    }

    func getImageURL(for photoID: String) -> AnyPublisher<FlickrImageResponse, Error> {
        Just(FlickrImageResponse.stub(resourceName: "get-sizes"))
            .mapError { _ in APIError.badResponse }
            .eraseToAnyPublisher()
    }
}
