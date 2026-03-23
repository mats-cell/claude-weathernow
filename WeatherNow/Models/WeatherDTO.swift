import Foundation

// Raw Decodable types that mirror the Open-Meteo JSON structure exactly.
// Nothing outside of WeatherService and WeatherViewModel should depend on these.

struct WeatherResponseDTO: Decodable {
    let current: CurrentWeatherDTO
    let daily: DailyForecastDTO
}

struct CurrentWeatherDTO: Decodable {
    let time: String
    let temperature2m: Double
    let apparentTemperature: Double
    let weatherCode: Int
    let windSpeed10m: Double
    let relativeHumidity2m: Int
    let uvIndex: Double

    enum CodingKeys: String, CodingKey {
        case time
        case temperature2m        = "temperature_2m"
        case apparentTemperature  = "apparent_temperature"
        case weatherCode          = "weather_code"
        case windSpeed10m         = "wind_speed_10m"
        case relativeHumidity2m   = "relative_humidity_2m"
        case uvIndex              = "uv_index"
    }
}

struct DailyForecastDTO: Decodable {
    let time: [String]
    let weatherCode: [Int]
    let temperature2mMax: [Double]
    let temperature2mMin: [Double]
    let precipitationProbabilityMax: [Int]

    enum CodingKeys: String, CodingKey {
        case time
        case weatherCode                 = "weather_code"
        case temperature2mMax            = "temperature_2m_max"
        case temperature2mMin            = "temperature_2m_min"
        case precipitationProbabilityMax = "precipitation_probability_max"
    }
}
