import SwiftUI

enum ImageGalleryBuilder {

    static func makeImageGalleryView(container: DIContainer) -> some View {
        let viewModel = ImageGalleryViewModel(container: container)
        return ImageGalleryView(viewModel: viewModel)
    }
}
