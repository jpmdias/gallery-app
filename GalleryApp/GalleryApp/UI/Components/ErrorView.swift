import SwiftUI

struct ErrorView: View {

    let error: Error
    let retryAction: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Text("Oops! Something went wrong.")
                .font(.title)
            Text(error.localizedDescription)
                .font(.callout)
                .multilineTextAlignment(.center)
            Button(action: retryAction) {
                Text("Try Again")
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
