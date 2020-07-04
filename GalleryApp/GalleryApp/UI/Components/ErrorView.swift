import SwiftUI

struct ErrorView: View {

    let error: Error
    let retryAction: () -> Void

    var body: some View {
        VStack(spacing: 5) {
            Text("generic_error_occured_title")
                .multilineTextAlignment(.center)
                .font(.body)
            Text("(\(error.localizedDescription))")
                .font(.caption)
                .multilineTextAlignment(.center)
            Button(action: retryAction) {
                Text("generic_error_try_again")
            }
        }
    }
}

struct ErrorView_Previews: PreviewProvider {
    static var previews: some View {
        ErrorView(
            error: NSError(
                domain: "",
                code: 1,
                userInfo: [NSLocalizedDescriptionKey: "An Error Occured"]
            )
        ) {}
    }
}
