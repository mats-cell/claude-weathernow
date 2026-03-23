import SwiftUI

struct LocationPickerView: View {
    @Environment(WeatherViewModel.self) private var viewModel

    var body: some View {
        GlassCard(padding: 12) {
            HStack(spacing: 8) {
                LocationButton(isActive: viewModel.isUsingCurrentLocation) {
                    Task { await viewModel.useCurrentLocation() }
                }
                Divider()
                    .frame(height: 24)
                    .opacity(0.4)
                CityPickerMenu(selectedPlace: viewModel.selectedPlace) { place in
                    Task { await viewModel.selectPlace(place) }
                }
            }
        }
        .disabled(viewModel.state == .loading)
        .opacity(viewModel.state == .loading ? 0.55 : 1)
        .animation(.easeInOut(duration: 0.15), value: viewModel.state == .loading)
    }
}

#Preview {
    LocationPickerView()
        .environment(WeatherViewModel())
        .environment(FavoritesStore())
        .padding()
}
