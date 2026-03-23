import SwiftUI

struct PermissionDeniedView: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        StatusCardView(
            symbol: "location.slash",
            title: "Location Access Needed",
            message: "Enable location access in Settings to show weather for your current position, or choose a city above.",
            action: .init(label: "Open Settings", systemImage: "gear") {
                if let url = URL(string: "app-settings:") {
                    openURL(url)
                }
            }
        )
    }
}

#Preview {
    PermissionDeniedView()
        .padding()
}
