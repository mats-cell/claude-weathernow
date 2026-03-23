import SwiftUI

struct CurrentWeatherCard: View {
    let current: CurrentConditions

    var body: some View {
        GlassCard {
            VStack(spacing: 20) {
                WeatherHeroSection(current: current)
                Divider().opacity(0.3)
                WeatherDetailGrid(current: current)
            }
        }
    }
}

#Preview {
    CurrentWeatherCard(current: WeatherData.mock.current)
        .padding()
}
