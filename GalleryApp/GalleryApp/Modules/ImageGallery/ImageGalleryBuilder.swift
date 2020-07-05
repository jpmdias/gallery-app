import SwiftUI

enum ImageGalleryBuilder {
    
    static func makeImageGalleryView(container: DIContainer) -> some View {
        let viewModel = ImageGalleryViewModel(container: container)
        return ImageGalleryView(viewModel: viewModel)
    }
    
    static func makeFlickrImageView(container: DIContainer, photoID: String) -> some View {
        let viewModel = FlickrImageViewModel(container: container, photoID: photoID)
        return FlickrImageView(viewModel: viewModel)
    }
}
