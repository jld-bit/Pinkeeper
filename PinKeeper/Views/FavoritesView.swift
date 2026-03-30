import SwiftUI
import SwiftData

struct FavoritesView: View {
    @Query private var places: [SavedPlace]

    var favorites: [SavedPlace] {
        places.filter(\.isFavorite).sorted(by: { $0.dateSaved > $1.dateSaved })
    }

    var body: some View {
        NavigationStack {
            if favorites.isEmpty {
                ContentUnavailableView(
                    "No Favorites Yet",
                    systemImage: "heart",
                    description: Text("Save a place as favorite from the Saved Places list.")
                )
            } else {
                List(favorites) { place in
                    NavigationLink {
                        PlaceDetailView(place: place)
                    } label: {
                        PlaceCardView(place: place)
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Favorites")
    }
}
