import SwiftUI

enum ImageGalleryBuilder {

    static func makeImageGalleryView() -> some View {
        let viewModel = ImageGalleryViewModel()
        return ImageGalleryView(viewModel: viewModel)
    }
}
