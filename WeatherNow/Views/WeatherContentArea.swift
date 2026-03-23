import SwiftUI

/// Routes to the appropriate content view based on the current WeatherState.
struct WeatherContentArea: View {
    @Environment(WeatherViewModel.self) private var viewModel

    var body: some View {
        Group {
            switch viewModel.state {
            case .idle, .loading:
                LoadingView()
                    .transition(.opacity)
            case .loaded:
                if let current = viewModel.currentWeather, !viewModel.dailyForecast.isEmpty {
                    WeatherView(current: current, forecast: viewModel.dailyForecast)
                        .transition(.opacity)
                } else {
                    EmptyDataView()
                        .transition(.opacity)
                }
            case .error:
                ErrorView(message: LocalizedStringKey(viewModel.errorMessage ?? "Something went wrong.")) {
                    Task { await viewModel.refresh() }
                }
                .transition(.opacity)
            case .permissionDenied:
                PermissionDeniedView()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: viewModel.state)
    }
}

#Preview("Loaded") {
    ScrollView {
        WeatherContentArea()
            .padding(.horizontal, 20)
    }
    .environment({
        let vm = WeatherViewModel()
        vm.state = .loaded
        vm.currentWeather = WeatherData.mock.current
        vm.dailyForecast = WeatherData.mock.forecast
        return vm
    }())
}

#Preview("Loading") {
    WeatherContentArea()
        .padding(.horizontal, 20)
        .environment({
            let vm = WeatherViewModel()
            vm.state = .loading
            return vm
        }())
}

#Preview("Error") {
    WeatherContentArea()
        .padding(.horizontal, 20)
        .environment({
            let vm = WeatherViewModel()
            vm.state = .error
            vm.errorMessage = "The network connection was lost."
            return vm
        }())
}

#Preview("Permission Denied") {
    WeatherContentArea()
        .padding(.horizontal, 20)
        .environment({
            let vm = WeatherViewModel()
            vm.state = .permissionDenied
            return vm
        }())
}
