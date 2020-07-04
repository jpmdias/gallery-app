import SwiftUI

struct ImageGalleryView: View {

    @ObservedObject private(set) var viewModel: ImageGalleryViewModel

    var body: some View {
        NavigationView {
            ScrollView(.vertical) {
                contentView
            }
            .navigationBarTitle("app_title")
        }
    }

    private var contentView: AnyView {
        switch viewModel.state {
            case .loading:
                return AnyView(loadingView)
            case .failed(let error):
                return AnyView(failedView(error: error))
            case .loaded(let content):
                return AnyView(loadedView(content: content))
        }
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

    private func loadedView(content: [Image]) -> some View {
        EmptyView()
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
        ImageGalleryBuilder.makeImageGalleryView()
    }
}
#endif
