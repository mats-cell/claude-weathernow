import SwiftUI

@main
struct WeatherNowApp: App {
    @State private var viewModel = WeatherViewModel()
    @State private var favoritesStore = FavoritesStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(viewModel)
                .environment(favoritesStore)
        }
    }
}
