import Combine
import Foundation

protocol FlickrProvider {
    func search(query: String, page: Int) -> AnyPublisher<FlickrSearchResponse, Error>
    func getImageURL(for photoID: String) -> AnyPublisher<FlickrImageResponse, Error>
}

extension ServiceManager: FlickrProvider {
    func search(query: String, page: Int = 1) -> AnyPublisher<FlickrSearchResponse, Error> {
        get(path: "", params: [
            "method": "flickr.photos.search",
            "tags": query,
            "page": String(page),
            "per_page": "30"
        ])
    }
    
    func getImageURL(for photoID: String) -> AnyPublisher<FlickrImageResponse, Error> {
        get(path: "", params: [
            "method": "flickr.photos.getSizes",
            "photo_id": photoID
        ])
    }
}
