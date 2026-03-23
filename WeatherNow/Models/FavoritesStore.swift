import Foundation
import Observation

/// Persists the set of favorited predefined places across app launches.
@Observable
@MainActor
final class FavoritesStore {

    private(set) var favoriteKeys: Set<String> = []
    private let defaultsKey = "favorites.v1"

    init() {
        if let saved = UserDefaults.standard.stringArray(forKey: defaultsKey) {
            favoriteKeys = Set(saved)
        }
    }

    // MARK: - Querying

    func isFavorite(_ place: Place) -> Bool {
        favoriteKeys.contains(place.persistentKey)
    }

    var favoritePlaces: [Place] {
        Place.predefined.filter { isFavorite($0) }
    }

    // MARK: - Mutating

    func toggle(_ place: Place) {
        if favoriteKeys.contains(place.persistentKey) {
            favoriteKeys.remove(place.persistentKey)
        } else {
            favoriteKeys.insert(place.persistentKey)
        }
        UserDefaults.standard.set(Array(favoriteKeys), forKey: defaultsKey)
    }
}
