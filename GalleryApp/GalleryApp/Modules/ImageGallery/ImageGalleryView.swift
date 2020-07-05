import SwiftUI

struct ImageGalleryView: View {

    @ObservedObject private(set) var viewModel: ImageGalleryViewModel

    var body: some View {
        NavigationView {
            contentView
                .resignKeyboardOnDragGesture()
        }
    }

    private var contentView: AnyView {
        switch viewModel.state {
            case .initial:
                return AnyView(initialView)
            case .loading:
                return AnyView(loadingView)
            case .failed(let error):
                return AnyView(failedView(error: error))
            case .loaded(let content):
                return AnyView(loadedView(content: content))
        }
    }

    private var searchView: some View {
        SearchBarView(
            placeholder: "image_search_placeholder",
            text: $viewModel.query,
            onSubmit: viewModel.search
        )
    }

    private var initialView: some View {
        VStack {
            searchView
            Spacer()
        }
        .navigationBarTitle("app_title")
        .navigationBarHidden(!viewModel.query.isEmpty)
    }

    private var loadingView: some View {
        VStack(spacing: 10) {
            searchView
            ActivityIndicatorView(style: .large)
                .padding(.top, 10)
            Text("image_gallery_loading_images")
                .bold()
                .font(.callout)
            Spacer()
        }
        .navigationBarHidden(true)
    }

    private func loadedView(content: [URL]) -> some View {
        VStack(spacing: 0) {
            searchView
            GridView(content, columns: (2, 3)) { imageURL in
                GalleryImageView(url: imageURL, cache: self.viewModel.imageCache)
            }
        }
        .navigationBarHidden(true)
    }

    private func failedView(error: Error) -> some View {
        VStack(spacing: 20) {
            searchView
            ErrorView(error: error) {
                // TODO: Retry Action
            }
            Spacer()
        }
        .navigationBarTitle("app_title")
        .navigationBarHidden(!viewModel.query.isEmpty)
    }
}

#if DEBUG
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ImageGalleryBuilder.makeImageGalleryView(
            provider: ServiceManager(session: URLSession.shared),
            imageCache: ImageCache()
        )
    }
}
#endif
