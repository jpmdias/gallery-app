import SwiftUI

struct GalleryImageView: View {

    @ObservedObject private var loader: ImageLoader

    init(url: URL, cache: ImageCache) {
        self.loader = ImageLoader(url: url, cache: cache)
    }

    var body: some View {
        content
            .onAppear(perform: loader.load)
            .onDisappear(perform: loader.cancel)
    }

    private var content: some View {
        Group {
            if loader.image != nil {
                Image(uiImage: loader.image!)
                    .resizable()
                    .scaledToFit()
            } else {
                ActivityIndicatorView(style: .medium)
            }
        }
    }
}
