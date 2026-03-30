import SwiftUI
import SwiftData

@main
struct PinKeeperApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
        .modelContainer(for: SavedPlace.self)
    }
}
