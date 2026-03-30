import SwiftUI
import PhotosUI
import SwiftData

struct EditPlaceView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject private var viewModel: PlacesViewModel

    @Bindable var place: SavedPlace

    @State private var name: String = ""
    @State private var category: String = ""
    @State private var notes: String = ""
    @State private var photoData: Data?
    @State private var selectedPhoto: PhotosPickerItem?

    var body: some View {
        NavigationStack {
            Form {
                Section("Info") {
                    TextField("Name", text: $name)
                    TextField("Category", text: $category)
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section("Photo") {
                    PhotosPicker(selection: $selectedPhoto, matching: .images) {
                        Label("Choose Photo", systemImage: "photo")
                    }
                    .onChange(of: selectedPhoto) { _, newValue in
                        Task {
                            if let data = try? await newValue?.loadTransferable(type: Data.self) {
                                photoData = data
                            }
                        }
                    }

                    if let photoData, let uiImage = UIImage(data: photoData) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 220)
                    }
                }
            }
            .navigationTitle("Edit Place")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.update(
                            place: place,
                            name: name,
                            category: category,
                            notes: notes,
                            photoData: photoData,
                            context: modelContext
                        )
                        dismiss()
                    }
                }
            }
        }
        .onAppear {
            name = place.customName
            category = place.category
            notes = place.notes
            photoData = place.photoData
        }
    }
}
