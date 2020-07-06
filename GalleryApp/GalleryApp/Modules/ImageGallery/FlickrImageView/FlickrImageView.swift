import SwiftUI

struct FlickrImageView: View {
    
    @ObservedObject private(set) var viewModel: FlickrImageViewModel
    
    var body: some View {
        Group {
            if viewModel.image != nil {
                if viewModel.image!.imageAsset == nil {
                    errorView
                } else {
                    imageView
                }
            } else {
                loadingView
            }
        }
        .onAppear(perform: viewModel.observe)
        .onDisappear(perform: viewModel.cancel)
    }
    
    var imageView: some View {
        Image(uiImage: viewModel.image!)
            .resizable()
            .scaledToFit()
    }
    
    var loadingView: some View {
        VStack(alignment: .center) {
            Spacer()
            ActivityIndicatorView(style: .large)
            Spacer()
        }
    }
    
    var errorView: some View {
        VStack(alignment: .center) {
            Spacer()
            Text("image_not_loading")
                .font(.caption)
                .multilineTextAlignment(.center)
            Spacer()
        }
    }
}
