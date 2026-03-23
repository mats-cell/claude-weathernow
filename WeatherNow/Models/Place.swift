import CoreLocation

struct Place: Identifiable, Hashable, Sendable {
    let id: UUID
    let name: String
    let countryCode: String
    let latitude: Double
    let longitude: Double

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    /// Stable string key used for persisting favorites across app launches.
    /// UUID is session-only; this key is derived from content and is launch-stable.
    var persistentKey: String { "\(countryCode).\(name)" }

    // MARK: - Predefined cities

    static let predefined: [Place] = [
        Place(id: UUID(), name: "Stockholm", countryCode: "SE", latitude: 59.3293,  longitude: 18.0686),
        Place(id: UUID(), name: "Göteborg",  countryCode: "SE", latitude: 57.7089,  longitude: 11.9746),
        Place(id: UUID(), name: "Malmö",     countryCode: "SE", latitude: 55.6050,  longitude: 13.0038),
        Place(id: UUID(), name: "Uppsala",    countryCode: "SE", latitude: 59.8586,  longitude: 17.6389),
        Place(id: UUID(), name: "Eskilstuna", countryCode: "SE", latitude: 59.3666,  longitude: 16.5077),
        Place(id: UUID(), name: "Visby",     countryCode: "SE", latitude: 57.6348,  longitude: 18.2948),
        Place(id: UUID(), name: "London",    countryCode: "GB", latitude: 51.5074,  longitude: -0.1278),
        Place(id: UUID(), name: "Palma",     countryCode: "ES", latitude: 39.5696,  longitude:  2.6502),
    ]
}
