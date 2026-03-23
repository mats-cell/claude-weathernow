import SwiftUI

struct EmptyDataView: View {
    var body: some View {
        StatusCardView(
            symbol: "sun.haze",
            title: "No Forecast Available",
            message: "Weather data for this location isn't available right now."
        )
    }
}

#Preview {
    EmptyDataView()
        .padding()
}
