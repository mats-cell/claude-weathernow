import SwiftUI

struct WeatherDetailGrid: View {
    let current: CurrentConditions

    private let formatter = TemperatureFormatter.shared

    var body: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
            DetailChip(
                symbol: "thermometer.medium",
                label: "Feels Like",
                value: formatter.heroString(fromCelsius: current.apparentTemperature),
                accessibilityLabel: "Feels like \(formatter.string(fromCelsius: current.apparentTemperature))"
            )
            DetailChip(
                symbol: "wind",
                label: "Wind",
                value: "\(Int(current.windSpeed.rounded())) km/h",
                accessibilityLabel: "Wind speed \(Int(current.windSpeed.rounded())) kilometres per hour"
            )
            DetailChip(
                symbol: "humidity",
                label: "Humidity",
                value: "\(current.humidity)%",
                accessibilityLabel: "Humidity \(current.humidity) percent"
            )
            DetailChip(
                symbol: "sun.max",
                label: "UV Index",
                value: "\(Int(current.uvIndex.rounded()))",
                accessibilityLabel: "UV index \(Int(current.uvIndex.rounded()))"
            )
        }
    }
}

// MARK: - Detail Chip

private struct DetailChip: View {
    let symbol: String
    let label: String
    let value: String
    let accessibilityLabel: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 4) {
                Image(systemName: symbol)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Text(value)
                .font(.callout)
                .fontWeight(.semibold)
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(.white.opacity(0.07))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
    }
}

// MARK: - Preview

#Preview {
    WeatherDetailGrid(current: WeatherData.mock.current)
        .padding()
}
