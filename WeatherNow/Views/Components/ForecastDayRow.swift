import SwiftUI

struct ForecastDayRow: View {
    let day: DayForecast

    private var weatherCode: WeatherCode { WeatherCode(code: day.weatherCode) }
    private let formatter = TemperatureFormatter.shared

    var body: some View {
        HStack(spacing: 0) {
            Text(day.dayLabel)
                .font(.body)
                .foregroundStyle(.primary)
                .frame(width: 72, alignment: .leading)

            VStack(spacing: 2) {
                Image(systemName: weatherCode.symbolName)
                    .font(.system(size: 20))
                    .foregroundStyle(.secondary)
                if let prob = day.precipitationProbability, prob > 0 {
                    Text("\(prob)%")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(width: 36)
            .accessibilityHidden(true)

            Spacer()

            HStack(spacing: 6) {
                Text(formatter.heroString(fromCelsius: day.tempMax))
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundStyle(.primary)
                    .contentTransition(.numericText())
                    .animation(.spring(duration: 0.4), value: day.tempMax)

                Text(formatter.heroString(fromCelsius: day.tempMin))
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .contentTransition(.numericText())
                    .animation(.spring(duration: 0.4), value: day.tempMin)
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityDescription)
    }

    private var accessibilityDescription: String {
        "\(day.dayLabel), \(weatherCode.description), " +
        "high \(formatter.string(fromCelsius: day.tempMax)), " +
        "low \(formatter.string(fromCelsius: day.tempMin))"
    }
}

#Preview {
    VStack(spacing: 0) {
        ForEach(WeatherData.mock.forecast) { day in
            ForecastDayRow(day: day)
        }
    }
    .background(.ultraThinMaterial)
    .clipShape(RoundedRectangle(cornerRadius: 20))
    .padding()
}
