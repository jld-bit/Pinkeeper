import Foundation
import SwiftData

@Model
final class SavedPlace {
    var id: UUID
    var customName: String
    var address: String
    var latitude: Double
    var longitude: Double
    var dateSaved: Date
    var category: String
    var notes: String
    var isFavorite: Bool
    var photoData: Data?

    init(
        id: UUID = UUID(),
        customName: String,
        address: String,
        latitude: Double,
        longitude: Double,
        dateSaved: Date = .now,
        category: String = "",
        notes: String = "",
        isFavorite: Bool = false,
        photoData: Data? = nil
    ) {
        self.id = id
        self.customName = customName
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.dateSaved = dateSaved
        self.category = category
        self.notes = notes
        self.isFavorite = isFavorite
        self.photoData = photoData
    }

    var titleForDisplay: String {
        let trimmedName = customName.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmedName.isEmpty ? address : trimmedName
    }
}
