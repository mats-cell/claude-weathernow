import SwiftUI

struct ForecastSection: View {
    let forecast: [DayForecast]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("7-Day Forecast")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)
                .accessibilityAddTraits(.isHeader)

            GlassCard(padding: 0) {
                VStack(spacing: 0) {
                    ForEach(Array(forecast.enumerated()), id: \.element.id) { index, day in
                        ForecastDayRow(day: day)
                        if index < forecast.count - 1 {
                            Divider()
                                .padding(.horizontal, 16)
                                .opacity(0.5)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ForecastSection(forecast: WeatherData.mock.forecast)
        .padding()
}
