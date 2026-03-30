import Foundation
import SwiftData

@MainActor
final class StorageManager {
    func save(context: ModelContext) {
        do {
            try context.save()
        } catch {
            print("Failed to save context: \(error.localizedDescription)")
        }
    }

    func delete(_ place: SavedPlace, context: ModelContext) {
        context.delete(place)
        save(context: context)
    }
}
