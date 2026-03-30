import SwiftUI
import MapKit
import SwiftData

struct PlaceDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject private var viewModel: PlacesViewModel

    @Bindable var place: SavedPlace
    @State private var showEditSheet = false

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let data = place.photoData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 220)
                        .frame(maxWidth: .infinity)
                        .clipped()
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                Map {
                    Marker(place.titleForDisplay, coordinate: coordinate)
                }
                .frame(height: 250)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                detailLine(title: "Name", value: place.titleForDisplay)
                detailLine(title: "Address", value: place.address)
                detailLine(title: "Latitude", value: String(place.latitude))
                detailLine(title: "Longitude", value: String(place.longitude))
                detailLine(title: "Date Saved", value: place.dateSaved.formatted(date: .abbreviated, time: .shortened))
                detailLine(title: "Category", value: place.category.isEmpty ? "—" : place.category)
                detailLine(title: "Notes", value: place.notes.isEmpty ? "—" : place.notes)

                Button {
                    openInAppleMaps()
                } label: {
                    Label("Navigate", systemImage: "car.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
        .navigationTitle("Place Details")
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button("Favorite") {
                    viewModel.toggleFavorite(place, context: modelContext)
                }

                Button("Edit") {
                    showEditSheet = true
                }
            }
        }
        .sheet(isPresented: $showEditSheet) {
            EditPlaceView(place: place)
        }
    }

    private func detailLine(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.body)
        }
    }

    private func openInAppleMaps() {
        let mapItem = MKMapItem(placemark: MKPlacemark(coordinate: coordinate))
        mapItem.name = place.titleForDisplay
        mapItem.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving])
    }
}
