import Foundation
import CoreLocation
import SwiftData
import UIKit

@MainActor
final class PlacesViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var draftName: String = ""
    @Published var draftCategory: String = ""
    @Published var draftNotes: String = ""
    @Published var selectedPhotoData: Data?
    @Published var saveErrorMessage: String?

    private let storageManager = StorageManager()

    func saveCurrentLocation(
        location: CLLocation,
        address: String?,
        context: ModelContext
    ) {
        let fallbackAddress = String(format: "%.6f, %.6f", location.coordinate.latitude, location.coordinate.longitude)
        let finalAddress = (address?.isEmpty == false) ? address! : fallbackAddress

        let nameCandidate = draftName.trimmingCharacters(in: .whitespacesAndNewlines)
        let finalName = nameCandidate.isEmpty ? finalAddress : nameCandidate

        let place = SavedPlace(
            customName: finalName,
            address: finalAddress,
            latitude: location.coordinate.latitude,
            longitude: location.coordinate.longitude,
            category: draftCategory,
            notes: draftNotes,
            photoData: selectedPhotoData
        )

        context.insert(place)
        storageManager.save(context: context)
        clearDraft()
    }

    func clearDraft() {
        draftName = ""
        draftCategory = ""
        draftNotes = ""
        selectedPhotoData = nil
    }

    func delete(_ place: SavedPlace, context: ModelContext) {
        storageManager.delete(place, context: context)
    }

    func toggleFavorite(_ place: SavedPlace, context: ModelContext) {
        place.isFavorite.toggle()
        storageManager.save(context: context)
    }

    func update(
        place: SavedPlace,
        name: String,
        category: String,
        notes: String,
        photoData: Data?,
        context: ModelContext
    ) {
        place.customName = name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? place.address : name
        place.category = category
        place.notes = notes
        place.photoData = photoData
        storageManager.save(context: context)
    }

    func filteredPlaces(from places: [SavedPlace]) -> [SavedPlace] {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return places.sorted(by: { $0.dateSaved > $1.dateSaved })
        }

        let term = searchText.lowercased()
        return places
            .filter { place in
                place.titleForDisplay.lowercased().contains(term) ||
                place.category.lowercased().contains(term)
            }
            .sorted(by: { $0.dateSaved > $1.dateSaved })
    }

    func asUIImage() -> UIImage? {
        guard let selectedPhotoData else { return nil }
        return UIImage(data: selectedPhotoData)
    }
}
