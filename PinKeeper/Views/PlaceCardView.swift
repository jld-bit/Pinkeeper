import SwiftUI

struct PlaceCardView: View {
    let place: SavedPlace

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(place.titleForDisplay)
                    .font(.headline)
                Spacer()
                if place.isFavorite {
                    Image(systemName: "heart.fill")
                        .foregroundStyle(.pink)
                }
            }

            Text(place.address)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {
                if !place.category.isEmpty {
                    Label(place.category, systemImage: "tag")
                }

                Spacer()
                Text(place.dateSaved, style: .date)
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 8)
    }
}
