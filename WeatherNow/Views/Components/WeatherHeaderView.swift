import SwiftUI

struct WeatherHeaderView: View {
    let locationName: String
    let state: WeatherState
    let updatedAt: Date?
    let selectedPlace: Place?

    @Environment(FavoritesStore.self) private var favorites

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(locationName)
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                    .accessibilityAddTraits(.isHeader)

                subtitleView
            }

            if let place = selectedPlace {
                Spacer(minLength: 0)
                favoriteButton(for: place)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: selectedPlace?.persistentKey)
    }

    // MARK: - Subviews

    @ViewBuilder
    private var subtitleView: some View {
        switch state {
        case .loading:
            Text("Loading…")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .transition(.opacity)
        case .loaded:
            if let date = updatedAt {
                TimelineView(.periodic(from: .now, by: 30)) { context in
                    Text(updatedAtString(date, relativeTo: context.date))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .transition(.opacity)
            }
        default:
            EmptyView()
        }
    }

    private func favoriteButton(for place: Place) -> some View {
        let isFav = favorites.isFavorite(place)
        return Button {
            withAnimation(.spring(duration: 0.3, bounce: 0.5)) {
                favorites.toggle(place)
            }
        } label: {
            Image(systemName: isFav ? "star.fill" : "star")
                .font(.title3)
                .foregroundStyle(isFav ? Color.yellow : Color.secondary)
                .contentTransition(.symbolEffect(.replace))
        }
        .accessibilityLabel(isFav ? Text("Remove from favorites") : Text("Add to favorites"))
        .padding(.top, 6)
    }

    // MARK: - Helpers

    private func updatedAtString(_ date: Date, relativeTo now: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        let relative = formatter.localizedString(for: date, relativeTo: now)
        return String(format: String(localized: "Updated %@"), relative)
    }
}

// MARK: - Previews

#Preview("With subtitle") {
    WeatherHeaderView(
        locationName: "Eskilstuna",
        state: .loaded,
        updatedAt: Date(),
        selectedPlace: Place.predefined.first
    )
    .environment(FavoritesStore())
    .padding()
}

#Preview("Loading") {
    WeatherHeaderView(
        locationName: "WeatherNow",
        state: .loading,
        updatedAt: nil,
        selectedPlace: nil
    )
    .environment(FavoritesStore())
    .padding()
}

#Preview("No subtitle") {
    WeatherHeaderView(
        locationName: "Eskilstuna",
        state: .idle,
        updatedAt: nil,
        selectedPlace: nil
    )
    .environment(FavoritesStore())
    .padding()
}
