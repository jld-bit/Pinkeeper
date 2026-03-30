import SwiftUI
import SwiftData

struct SavedPlacesView: View {
    @EnvironmentObject private var viewModel: PlacesViewModel
    @Environment(\.modelContext) private var modelContext
    @Query private var places: [SavedPlace]

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.filteredPlaces(from: places)) { place in
                    NavigationLink {
                        PlaceDetailView(place: place)
                    } label: {
                        PlaceCardView(place: place)
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            viewModel.delete(place, context: modelContext)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                    .swipeActions(edge: .leading) {
                        Button {
                            viewModel.toggleFavorite(place, context: modelContext)
                        } label: {
                            Label("Favorite", systemImage: place.isFavorite ? "heart.slash" : "heart")
                        }
                        .tint(.pink)
                    }
                }
            }
            .listStyle(.plain)
            .searchable(text: $viewModel.searchText, prompt: "Search by name or category")
            .navigationTitle("Saved Places")
        }
    }
}
