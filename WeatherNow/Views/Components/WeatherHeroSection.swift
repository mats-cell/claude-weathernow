import SwiftUI

struct WeatherHeroSection: View {
    let current: CurrentConditions

    private var weatherCode: WeatherCode { WeatherCode(code: current.weatherCode) }
    private let formatter = TemperatureFormatter.shared

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: weatherCode.symbolName)
                .font(.system(size: 60))
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)

            Text(formatter.heroString(fromCelsius: current.temperature))
                .font(.system(size: 80, weight: .thin))
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
                .contentTransition(.numericText())
                .animation(.spring(duration: 0.4), value: current.temperature)
                .accessibilityLabel(
                    "\(Int(current.temperature.rounded())) \(temperatureUnitLabel)"
                )

            Text(weatherCode.description)
                .font(.title3)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private var temperatureUnitLabel: String {
        Locale.current.measurementSystem == .us ? "degrees Fahrenheit" : "degrees Celsius"
    }
}

#Preview("Clear sky") {
    WeatherHeroSection(current: CurrentConditions(
        temperature: 22, apparentTemperature: 20, weatherCode: 0,
        windSpeed: 8, humidity: 50, uvIndex: 6
    ))
    .padding()
}

#Preview("Rainy") {
    WeatherHeroSection(current: CurrentConditions(
        temperature: 12, apparentTemperature: 9, weatherCode: 63,
        windSpeed: 25, humidity: 90, uvIndex: 1
    ))
    .padding()
}
