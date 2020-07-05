import SwiftUI

struct ImageGalleryView: View {

    @ObservedObject private(set) var viewModel: ImageGalleryViewModel

    var body: some View {
        NavigationView {
            VStack {
                searchView
                contentView
                Spacer()
            }
            .navigationBarTitle("app_title")
            .navigationBarHidden(!viewModel.query.isEmpty)
            .resignKeyboardOnDragGesture()
        }
    }

    private var contentView: AnyView {
        switch viewModel.state {
            case .initial:
                return AnyView(EmptyView())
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

    private var loadingView: some View {
        VStack(spacing: 10) {
            ActivityIndicatorView(style: .large)
            Text("image_gallery_loading_images")
                .bold()
                .font(.callout)
        }
        .padding(.vertical, 20)
    }

    private func loadedView(content: [URL]) -> some View {
        List {
            ForEach(content, id: \.self) { imageURL in
                GalleryImageView(url: imageURL, cache: self.viewModel.imageCache)
                    .listRowInsets(EdgeInsets())
            }
        }
    }

    private func failedView(error: Error) -> some View {
        ErrorView(error: error) {
            // TODO: Retry Action
        }
        .padding(.vertical, 20)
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
