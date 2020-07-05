import SwiftUI

struct SearchBarView: UIViewRepresentable {

    let placeholder: String
    @Binding var text: String
    let onSubmit: () -> Void

    func updateUIView(_ uiView: UISearchBar, context: Context) {
        uiView.searchBarStyle = text.isEmpty ? .minimal : .prominent
    }

    func makeUIView(context: Context) -> UISearchBar {
        let searchBar = UISearchBar(frame: .zero)
        searchBar.placeholder = NSLocalizedString(placeholder, comment: "")
        searchBar.text = text
        searchBar.searchBarStyle = .minimal
        searchBar.delegate = context.coordinator
        return searchBar
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(text: $text, onSubmit: onSubmit)
    }
}

extension SearchBarView {

    final class Coordinator: NSObject, UISearchBarDelegate {

        @Binding var text: String
        private let onSubmit: () -> Void

        init(text: Binding<String>, onSubmit: @escaping () -> Void) {
            self._text = text
            self.onSubmit = onSubmit
        }

        func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
            searchBar.resignFirstResponder()
            searchBar.text.map { self.text = $0 }
            onSubmit()
        }
    }

}
