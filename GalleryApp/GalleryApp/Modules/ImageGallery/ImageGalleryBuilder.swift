import SwiftUI

enum ImageGalleryBuilder {

    static func makeImageGalleryView(provider: FlickrProvider) -> some View {
        let viewModel = ImageGalleryViewModel(provider: provider)
        return ImageGalleryView(viewModel: viewModel)
    }
}
