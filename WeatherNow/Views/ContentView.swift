import SwiftUI

struct ContentView: View {
    @Environment(WeatherViewModel.self) private var viewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                WeatherHeaderView(
                    locationName: viewModel.displayLocationName,
                    state: viewModel.state,
                    updatedAt: viewModel.updatedAt,
                    selectedPlace: viewModel.selectedPlace
                )
                LocationPickerView()
                WeatherContentArea()
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)
            .padding(.bottom, 40)
        }
        .background(Color(.systemBackground).ignoresSafeArea())
        .refreshable {
            await viewModel.refresh()
        }
        .task {
            await viewModel.onAppear()
        }
    }
}

// MARK: - Previews

#Preview("Loaded") {
    ContentView()
        .environment({
            let vm = WeatherViewModel()
            vm.state = .loaded
            vm.currentWeather = WeatherData.mock.current
            vm.dailyForecast = WeatherData.mock.forecast
            return vm
        }())
        .environment(FavoritesStore())
}

#Preview("Loading") {
    ContentView()
        .environment({
            let vm = WeatherViewModel()
            vm.state = .loading
            return vm
        }())
        .environment(FavoritesStore())
}

#Preview("Error") {
    ContentView()
        .environment({
            let vm = WeatherViewModel()
            vm.state = .error
            vm.errorMessage = "The network connection was lost."
            return vm
        }())
        .environment(FavoritesStore())
}

#Preview("Permission Denied") {
    ContentView()
        .environment({
            let vm = WeatherViewModel()
            vm.state = .permissionDenied
            return vm
        }())
        .environment(FavoritesStore())
}
