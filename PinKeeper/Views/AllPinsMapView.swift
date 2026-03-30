import SwiftUI
import SwiftData
import MapKit

struct AllPinsMapView: View {
    @Query private var places: [SavedPlace]
    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        NavigationStack {
            Map(position: $cameraPosition) {
                ForEach(places) { place in
                    Annotation(place.titleForDisplay, coordinate: CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude)) {
                        VStack(spacing: 4) {
                            Image(systemName: place.isFavorite ? "heart.circle.fill" : "mappin.circle.fill")
                                .foregroundStyle(place.isFavorite ? .pink : .red)
                                .font(.title2)
                            Text(place.titleForDisplay)
                                .font(.caption2)
                                .padding(4)
                                .background(.ultraThinMaterial)
                                .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
                        }
                    }
                }
            }
            .mapControls {
                MapCompass()
                MapScaleView()
                MapUserLocationButton()
            }
            .navigationTitle("Map")
            .onAppear {
                updateCamera()
            }
            .onChange(of: places.count) { _, _ in
                updateCamera()
            }
        }
    }

    private func updateCamera() {
        guard let first = places.first else { return }
        cameraPosition = .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: first.latitude, longitude: first.longitude),
                span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
            )
        )
    }
}
