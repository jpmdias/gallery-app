import Foundation

struct FlickrImageResponse {
    let url: URL
}

extension FlickrImageResponse: Decodable {

    enum CodingKeys: String, CodingKey {
        case label
        case sizes
        case size
        case url
    }

    private struct Size: Decodable {
        let label: String
        let source: String
    }

    init(from decoder: Decoder) throws {
        let json = try decoder.container(keyedBy: CodingKeys.self)
        let data = try json.nestedContainer(keyedBy: CodingKeys.self, forKey: .sizes)
        let size = try data.decode([Size].self, forKey: .size)
        if
            let url = size	.first(where: { $0.label == "Large Square" })
                .flatMap({ URL(string: $0.source) })
        {
            self.url = url
        } else {
            throw DecodingError.dataCorruptedError(
                forKey: .url,
                in: data,
                debugDescription: "Failed to find URL for the image."
            )
        }
    }
}
