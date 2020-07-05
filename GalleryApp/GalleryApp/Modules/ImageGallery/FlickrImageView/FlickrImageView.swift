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
        ActivityIndicatorView(style: .large)
            .frame(height: 150)
    }
    
    var errorView: some View {
        // TODO: Empty View
        EmptyView().background(Color.black)
    }
}
