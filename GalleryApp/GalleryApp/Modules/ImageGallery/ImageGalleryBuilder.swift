import SwiftUI

enum ImageGalleryBuilder {

    static func makeImageGalleryView(
        provider: FlickrProvider,
        imageCache: ImageCache
    ) -> some View {
        let viewModel = ImageGalleryViewModel(
            provider: provider,
            imageCache: imageCache
        )
        return ImageGalleryView(viewModel: viewModel)
    }
}
