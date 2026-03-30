import SwiftUI

struct RootTabView: View {
    @StateObject private var locationManager = LocationManager()
    @StateObject private var placesViewModel = PlacesViewModel()

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            SavedPlacesView()
                .tabItem {
                    Label("Saved Places", systemImage: "list.bullet.rectangle")
                }

            AllPinsMapView()
                .tabItem {
                    Label("Map", systemImage: "map.fill")
                }

            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart.fill")
                }
        }
        .environmentObject(locationManager)
        .environmentObject(placesViewModel)
    }
}
