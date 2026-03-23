import SwiftUI

struct CityPickerMenu: View {
    let selectedPlace: Place?
    let onSelect: (Place) -> Void

    @Environment(FavoritesStore.self) private var favorites

    var body: some View {
        Menu {
            let favs = favorites.favoritePlaces
            if !favs.isEmpty {
                Section("Favorites") {
                    ForEach(favs) { place in
                        Button {
                            onSelect(place)
                        } label: {
                            Label(place.name, systemImage: "star.fill")
                        }
                    }
                }
            }
            Section("Cities") {
                ForEach(Place.predefined) { place in
                    Button(place.name) { onSelect(place) }
                }
            }
        } label: {
            HStack(spacing: 6) {
                if let place = selectedPlace {
                    Text(place.name)
                        .lineLimit(1)
                } else {
                    Text("Choose City")
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.down")
                    .font(.caption)
                    .fontWeight(.medium)
            }
            .font(.subheadline)
            .fontWeight(.medium)
            .foregroundStyle(.primary)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(.white.opacity(0.07))
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .frame(maxWidth: .infinity)
        .accessibilityLabel(selectedPlace.map { Text("City: \($0.name)") } ?? Text("Choose a city"))
    }
}

#Preview("No selection") {
    CityPickerMenu(selectedPlace: nil) { _ in }
        .environment(FavoritesStore())
        .padding()
}

#Preview("City selected") {
    CityPickerMenu(selectedPlace: Place.predefined.first) { _ in }
        .environment(FavoritesStore())
        .padding()
}
