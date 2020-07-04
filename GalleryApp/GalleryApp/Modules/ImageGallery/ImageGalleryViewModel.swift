import SwiftUI
import Combine

final class ImageGalleryViewModel: ObservableObject {

    enum State {
        case initial
        case loading
        case loaded(content: [Image])
        case failed(error: Error)
    }

    @Published var state: State
    @Published var query: String

    private let provider: FlickrProvider
    private var cancelBag = Set<AnyCancellable>()

    init(provider: FlickrProvider) {
        self.provider = provider
        self.state = .initial
        self.query = ""
    }
}
