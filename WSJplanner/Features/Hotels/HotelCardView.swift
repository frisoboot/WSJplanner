import SwiftUI

struct HotelCardView: View {
    let hotel: Hotel
    @State private var showReviewSheet = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Header row
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(hotel.name)
                        .font(.subheadline.bold())
                    Text("\(hotel.city), \(hotel.countryCode)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Spacer()
                ParkingBadgeView(status: hotel.parkingStatus)
            }

            // Price row
            HStack {
                if let price = hotel.avgPrice {
                    Text("Gem. prijs: \u{20AC}\(price)/nacht")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    if price <= 80 {
                        Text("\u{20AC}80")
                            .font(.caption2.bold())
                            .foregroundColor(.green)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.green.opacity(0.15))
                            .cornerRadius(4)
                    }
                }
                if hotel.wsyApproved {
                    Spacer()
                    Text("WSY")
                        .font(.caption2.bold())
                        .foregroundColor(.wsyBlue)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.wsyBlue.opacity(0.15))
                        .cornerRadius(4)
                }
            }

            // Parking notes
            if let notes = hotel.parkingNotes {
                Text(notes)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .italic()
            }

            // Action buttons
            HStack(spacing: 12) {
                if let urlString = hotel.bookingUrl, let url = URL(string: urlString) {
                    Link(destination: url) {
                        Label("Boek", systemImage: "arrow.up.right.square")
                            .font(.caption.bold())
                    }
                    .buttonStyle(.bordered)
                    .tint(.wsyOrange)
                }

                Button {
                    openInMaps()
                } label: {
                    Label("Maps", systemImage: "map.fill")
                        .font(.caption.bold())
                }
                .buttonStyle(.bordered)
                .tint(.wsyBlue)

                Button {
                    showReviewSheet = true
                } label: {
                    Label("Beoordeel", systemImage: "star.bubble")
                        .font(.caption.bold())
                }
                .buttonStyle(.bordered)
                .tint(.green)
            }
            .frame(minHeight: 44)
        }
        .padding(.vertical, 4)
        .sheet(isPresented: $showReviewSheet) {
            ParkingReviewSheet(hotel: hotel)
        }
    }

    private func openInMaps() {
        let urlString = "maps://?ll=\(hotel.lat),\(hotel.lng)&q=\(hotel.name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"
        if let url = URL(string: urlString) {
            UIApplication.shared.open(url)
        }
    }
}

#Preview {
    List {
        HotelCardView(hotel: LocalHotels.allHotels[0])
        HotelCardView(hotel: LocalHotels.allHotels[2])
    }
}
