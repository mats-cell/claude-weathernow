import CoreLocation
import Observation

// MARK: - State

enum WeatherState: Equatable {
    case idle
    case loading
    case loaded
    case permissionDenied
    case error
}

// MARK: - ViewModel

@Observable
@MainActor
final class WeatherViewModel {

    // MARK: - Public State

    var state: WeatherState = .idle

    /// The explicitly selected city. `nil` when using device location.
    var selectedPlace: Place? = nil

    var currentWeather: CurrentConditions? = nil
    var dailyForecast: [DayForecast] = []
    var errorMessage: String? = nil

    // MARK: - Derived

    var isUsingCurrentLocation: Bool { selectedPlace == nil }

    var displayLocationName: String {
        selectedPlace?.name ?? weatherData?.locationName ?? String(localized: "WeatherNow")
    }

    var updatedAt: Date? {
        weatherData?.updatedAt
    }

    // MARK: - Private

    private var weatherData: WeatherData? = nil
    private let locationService = LocationService()
    private let weatherService = WeatherService()
    private var hasStarted = false

    // MARK: - Intent

    func onAppear() async {
        guard !hasStarted else { return }
        hasStarted = true
        await loadCurrentSource()
    }

    func refresh() async {
        guard !isLoading else { return }
        await loadCurrentSource()
    }

    func selectPlace(_ place: Place) async {
        guard !isLoading else { return }
        selectedPlace = place
        await loadWeather(for: place)
    }

    func useCurrentLocation() async {
        guard !isLoading else { return }
        if locationService.authorizationStatus == .denied ||
           locationService.authorizationStatus == .restricted {
            state = .permissionDenied
            return
        }
        selectedPlace = nil
        await loadWeatherForCurrentLocation()
    }

    // MARK: - Private

    private var isLoading: Bool { state == .loading }

    private func loadCurrentSource() async {
        if let place = selectedPlace {
            await loadWeather(for: place)
        } else {
            await loadWeatherForCurrentLocation()
        }
    }

    private func loadWeatherForCurrentLocation() async {
        state = .loading
        errorMessage = nil
        do {
            let clLocation = try await locationService.requestLocation()
            async let nameTask = weatherService.reverseGeocode(clLocation)
            async let forecastTask = weatherService.fetchForecast(
                latitude: clLocation.coordinate.latitude,
                longitude: clLocation.coordinate.longitude
            )
            let name = await nameTask
            let response = try await forecastTask
            commit(WeatherData(
                locationName: name ?? String(localized: "Current Location"),
                current: CurrentConditions(from: response.current),
                forecast: buildForecast(from: response.daily),
                updatedAt: Date()
            ))
        } catch LocationError.permissionDenied {
            let fallback = Place.predefined.first(where: { $0.name == "Eskilstuna" }) ?? Place.predefined[0]
            selectedPlace = fallback
            await loadWeather(for: fallback)
        } catch {
            state = .error
            errorMessage = error.localizedDescription
        }
    }

    private func loadWeather(for place: Place) async {
        state = .loading
        errorMessage = nil
        do {
            let response = try await weatherService.fetchForecast(
                latitude: place.latitude,
                longitude: place.longitude
            )
            commit(WeatherData(
                locationName: place.name,
                current: CurrentConditions(from: response.current),
                forecast: buildForecast(from: response.daily),
                updatedAt: Date()
            ))
        } catch {
            state = .error
            errorMessage = error.localizedDescription
        }
    }

    private func commit(_ data: WeatherData) {
        weatherData = data
        currentWeather = data.current
        dailyForecast = data.forecast
        state = .loaded
    }

    private func buildForecast(from daily: DailyForecastDTO) -> [DayForecast] {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return daily.time.indices.compactMap { i in
            guard let date = formatter.date(from: daily.time[i]),
                  i < daily.weatherCode.count,
                  i < daily.temperature2mMax.count,
                  i < daily.temperature2mMin.count else { return nil }
            return DayForecast(
                date: date,
                weatherCode: daily.weatherCode[i],
                tempMax: daily.temperature2mMax[i],
                tempMin: daily.temperature2mMin[i],
                precipitationProbability: daily.precipitationProbabilityMax.indices.contains(i)
                    ? daily.precipitationProbabilityMax[i]
                    : nil
            )
        }
    }
}
