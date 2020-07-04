import Foundation

struct Photo {
    let id: String
    let title: String
    var url: URL?
}

extension Photo: Decodable {}
