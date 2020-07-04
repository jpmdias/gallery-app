struct FlickrSearchResponse {
    let page: Int
    let photos: [Photo]
}

extension FlickrSearchResponse: Decodable {

    enum CodingKeys: String, CodingKey {
        case page
        case data = "photos"
        case photos = "photo"
    }

    public init(from decoder: Decoder) throws {
        let json = try decoder.container(keyedBy: CodingKeys.self)
        let data = try json.nestedContainer(keyedBy: CodingKeys.self, forKey: .data)
        page = try data.decode(Int.self, forKey: .page)
        photos = try data.decode([Photo].self, forKey: .photos)
    }
}
