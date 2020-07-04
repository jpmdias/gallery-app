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

    private var cancelBag = Set<AnyCancellable>()

    init() {
        self.state = .initial
        self.query = ""
    }
}
