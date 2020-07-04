import SwiftUI

struct ActivityIndicatorView: UIViewRepresentable {

    let style: UIActivityIndicatorView.Style

    func updateUIView(_ uiView: UIViewType, context: Context) {}

    func makeUIView(context: Context) -> some UIView {
        let view = UIActivityIndicatorView(style: style)
        view.startAnimating()
        return view
    }
}
