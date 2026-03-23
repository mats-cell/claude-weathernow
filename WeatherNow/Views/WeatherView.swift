import SwiftUI

struct WeatherView: View {
    let current: CurrentConditions
    let forecast: [DayForecast]

    var body: some View {
        VStack(spacing: 24) {
            CurrentWeatherCard(current: current)
            ForecastSection(forecast: forecast)
        }
    }
}

#Preview {
    ScrollView {
        WeatherView(current: WeatherData.mock.current, forecast: WeatherData.mock.forecast)
            .padding(.horizontal, 20)
    }
}
