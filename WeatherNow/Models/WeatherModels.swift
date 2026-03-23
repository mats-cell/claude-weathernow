import Foundation

// MARK: - View Models
// These types are consumed by the UI. They use domain-friendly names
// and carry no JSON decoding concerns.

struct CurrentConditions: Equatable {
    let temperature: Double         // °C
    let apparentTemperature: Double // °C
    let weatherCode: Int
    let windSpeed: Double           // km/h
    let humidity: Int               // 0–100
    let uvIndex: Double

    init(from dto: CurrentWeatherDTO) {
        temperature         = dto.temperature2m
        apparentTemperature = dto.apparentTemperature
        weatherCode         = dto.weatherCode
        windSpeed           = dto.windSpeed10m
        humidity            = dto.relativeHumidity2m
        uvIndex             = dto.uvIndex
    }

    /// Direct initialiser for previews and tests.
    init(
        temperature: Double,
        apparentTemperature: Double,
        weatherCode: Int,
        windSpeed: Double,
        humidity: Int,
        uvIndex: Double
    ) {
        self.temperature         = temperature
        self.apparentTemperature = apparentTemperature
        self.weatherCode         = weatherCode
        self.windSpeed           = windSpeed
        self.humidity            = humidity
        self.uvIndex             = uvIndex
    }
}

struct DayForecast: Identifiable, Equatable {
    let id = UUID()
    let date: Date
    let weatherCode: Int
    let tempMax: Double
    let tempMin: Double
    let precipitationProbability: Int?

    var dayLabel: String {
        if Calendar.current.isDateInToday(date) { return String(localized: "Today") }
        return date.formatted(.dateTime.weekday(.abbreviated))
    }
}

struct WeatherData: Equatable {
    let locationName: String
    let current: CurrentConditions
    let forecast: [DayForecast]
    let updatedAt: Date

}

// MARK: - Temperature Formatting

struct TemperatureFormatter {
    static let shared = TemperatureFormatter()

    private let unit: UnitTemperature
    private let measurementFormatter: MeasurementFormatter

    init() {
        unit = Locale.current.measurementSystem == .us ? .fahrenheit : .celsius
        measurementFormatter = MeasurementFormatter()
        measurementFormatter.numberFormatter.maximumFractionDigits = 0
        measurementFormatter.unitStyle = .short
    }

    /// Full formatted string with unit, e.g. "18°C"
    func string(fromCelsius celsius: Double) -> String {
        let m = Measurement(value: celsius, unit: UnitTemperature.celsius).converted(to: unit)
        return measurementFormatter.string(from: m)
    }

    /// Compact hero display: just number + degree symbol, e.g. "18°"
    func heroString(fromCelsius celsius: Double) -> String {
        let m = Measurement(value: celsius, unit: UnitTemperature.celsius).converted(to: unit)
        return "\(Int(m.value.rounded()))°"
    }
}

// MARK: - Mock Data (Previews & Skeletons)

extension WeatherData {
    static let mock = WeatherData(
        locationName: "San Francisco",
        current: CurrentConditions(
            temperature: 18.0,
            apparentTemperature: 16.0,
            weatherCode: 2,
            windSpeed: 12.0,
            humidity: 65,
            uvIndex: 4.0
        ),
        forecast: {
            let codes  = [0,    2,    3,    61,   1,    3,    0   ]
            let highs  = [22.0, 19.0, 17.0, 15.0, 18.0, 20.0, 23.0]
            let lows   = [12.0, 11.0, 10.0,  9.0, 11.0, 13.0, 14.0]
            let precip = [5,    20,   40,   80,   10,   35,   0   ]
            return (0..<7).map { i in
                DayForecast(
                    date: Calendar.current.date(byAdding: .day, value: i, to: Date()) ?? Date(),
                    weatherCode: codes[i],
                    tempMax: highs[i],
                    tempMin: lows[i],
                    precipitationProbability: precip[i]
                )
            }
        }(),
        updatedAt: Date()
    )
}
