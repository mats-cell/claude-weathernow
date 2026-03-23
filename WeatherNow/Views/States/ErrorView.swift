import SwiftUI

struct ErrorView: View {
    let message: LocalizedStringKey
    let onRetry: () -> Void

    var body: some View {
        StatusCardView(
            symbol: "cloud.bolt",
            title: "Couldn't Load Weather",
            message: message,
            action: .init(label: "Try Again", systemImage: "arrow.clockwise", handler: onRetry)
        )
    }
}

#Preview {
    ErrorView(message: "The network connection was lost.") {}
        .padding()
}
