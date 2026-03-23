import CoreLocation

struct WeatherService {
    private let session = URLSession.shared

    // MARK: - Forecast

    func fetchForecast(latitude: Double, longitude: Double) async throws -> WeatherResponseDTO {
        var components = URLComponents(string: "https://api.open-meteo.com/v1/forecast")!
        components.queryItems = [
            URLQueryItem(name: "latitude",  value: String(format: "%.4f", latitude)),
            URLQueryItem(name: "longitude", value: String(format: "%.4f", longitude)),
            URLQueryItem(name: "current",   value: [
                "temperature_2m",
                "apparent_temperature",
                "weather_code",
                "wind_speed_10m",
                "relative_humidity_2m",
                "uv_index",
            ].joined(separator: ",")),
            URLQueryItem(name: "daily", value: [
                "weather_code",
                "temperature_2m_max",
                "temperature_2m_min",
                "precipitation_probability_max",
            ].joined(separator: ",")),
            URLQueryItem(name: "timezone",     value: "auto"),
            URLQueryItem(name: "forecast_days", value: "7"),
        ]

        guard let url = components.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await session.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(WeatherResponseDTO.self, from: data)
    }

    // MARK: - Reverse Geocoding

    func reverseGeocode(_ location: CLLocation) async -> String? {
        guard let placemarks = try? await CLGeocoder().reverseGeocodeLocation(location) else {
            return nil
        }
        return placemarks.first?.locality
            ?? placemarks.first?.administrativeArea
            ?? placemarks.first?.name
    }
}
