import SwiftUI
import SwiftData
import PhotosUI

struct HomeView: View {
    @EnvironmentObject private var locationManager: LocationManager
    @EnvironmentObject private var viewModel: PlacesViewModel
    @Environment(\.modelContext) private var modelContext

    @State private var selectedPhoto: PhotosPickerItem?
    @State private var statusMessage: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    formSection

                    Button {
                        Task {
                            await saveCurrentLocationTapped()
                        }
                    } label: {
                        Text("Save Current Location")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.accentColor)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    }

                    if let statusMessage {
                        Text(statusMessage)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }

                    permissionCard
                }
                .padding()
            }
            .navigationTitle("PinKeeper")
            .onAppear {
                locationManager.requestLocationPermission()
            }
        }
    }

    private var formSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Place Details")
                .font(.headline)

            TextField("Custom name (optional)", text: $viewModel.draftName)
                .textFieldStyle(.roundedBorder)

            TextField("Category (optional)", text: $viewModel.draftCategory)
                .textFieldStyle(.roundedBorder)

            TextField("Notes (optional)", text: $viewModel.draftNotes, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .lineLimit(3...5)

            PhotosPicker(selection: $selectedPhoto, matching: .images) {
                Label("Add Photo (optional)", systemImage: "photo.badge.plus")
            }
            .onChange(of: selectedPhoto) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        viewModel.selectedPhotoData = data
                    }
                }
            }

            if let image = viewModel.asUIImage() {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 180)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
        }
        .padding()
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var permissionCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Location Permission")
                .font(.headline)

            Text(permissionText)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if locationManager.authorizationStatus == .denied || locationManager.authorizationStatus == .restricted {
                Text("Please open iPhone Settings → PinKeeper → Location and set to While Using the App.")
                    .font(.footnote)
                    .foregroundStyle(.red)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var permissionText: String {
        switch locationManager.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            return "Location access is enabled."
        case .notDetermined:
            return "PinKeeper will ask for your location on first use."
        case .restricted, .denied:
            return "Location access is unavailable."
        @unknown default:
            return "Unknown location status."
        }
    }

    private func saveCurrentLocationTapped() async {
        locationManager.fetchCurrentLocation()

        guard let location = locationManager.currentLocation else {
            statusMessage = locationManager.errorMessage ?? "Getting your location… try again in a moment."
            return
        }

        let address = await locationManager.reverseGeocode(location) ?? "Address unavailable"
        let chosenName = viewModel.draftName.trimmingCharacters(in: .whitespacesAndNewlines)
        let displayName = chosenName.isEmpty ? address : chosenName
        viewModel.saveCurrentLocation(location: location, address: address, context: modelContext)
        statusMessage = "Saved: \(displayName)"
    }
}
