import SwiftUI

final class ImageGalleryViewModel: ObservableObject {

    enum State {
        case loading
        case loaded(content: [Image])
        case failed(error: Error)
    }

    @Published var state: State

    init() {
        self.state = .loading
    }
}
