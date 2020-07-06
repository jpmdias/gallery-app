import Foundation

struct Photo {
    let id: String
    let title: String
}

extension Photo: Decodable {}

extension Photo: Identifiable, Equatable {}
