import SwiftUI

struct AccommodationView: View {
    var prefilledStops: [RouteStop]

    @State private var manualCity = ""
    @State private var hotelsByCity: [String: [Hotel]] = [:]
    @State private var isLoading = false

    init(prefilledStops: [RouteStop] = []) {
        self.prefilledStops = prefilledStops
    }

    private var stopCities: [String] {
        if prefilledStops.isEmpty {
            if manualCity.isEmpty { return [] }
            return [manualCity]
        }
        return prefilledStops.map { $0.city }
    }

    var body: some View {
        NavigationStack {
            Group {
                if stopCities.isEmpty {
                    emptyState
                } else {
                    hotelList
                }
            }
            .navigationTitle("Overnachtingen")
            .task {
                await loadHotels()
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 20) {
            Image(systemName: "bed.double.fill")
                .font(.system(size: 60))
                .foregroundColor(.wsyBlue)
            Text("Plan eerst een rit om hotels te zien")
                .font(.headline)
                .foregroundColor(.secondary)

            VStack(spacing: 8) {
                Text("Of zoek handmatig:")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                HStack {
                    TextField("Stadsnaam", text: $manualCity)
                        .textFieldStyle(.roundedBorder)
                    Button("Zoek") {
                        Task { await loadHotels() }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.wsyOrange)
                    .disabled(manualCity.isEmpty)
                }
                .padding(.horizontal, 40)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }

    private var hotelList: some View {
        List {
            ForEach(stopCities, id: \.self) { city in
                Section {
                    let hotels = sortedHotels(for: city)
                    if hotels.isEmpty {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.secondary)
                            Text("Geen hotels gevonden. Controleer je verbinding.")
                                .foregroundColor(.secondary)
                        }
                    } else {
                        ForEach(hotels) { hotel in
                            HotelCardView(hotel: hotel)
                        }
                    }

                    // Tip banner
                    HStack(spacing: 8) {
                        Image(systemName: "lightbulb.fill")
                            .foregroundColor(.wsyOrange)
                        Text("Tip: word lid van Club Accor - 10% korting + punten bij Ibis, Ibis Budget en Formule 1.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                } header: {
                    Label(city, systemImage: "mappin.and.ellipse")
                        .font(.headline)
                }
            }
        }
    }

    private func sortedHotels(for city: String) -> [Hotel] {
        let hotels = hotelsByCity[city] ?? []
        return hotels.sorted { a, b in
            if a.wsyApproved != b.wsyApproved { return a.wsyApproved }
            if a.parkingStatus != b.parkingStatus { return a.parkingStatus.sortOrder < b.parkingStatus.sortOrder }
            return (a.avgPrice ?? 999) < (b.avgPrice ?? 999)
        }
    }

    private func loadHotels() async {
        isLoading = true
        for city in stopCities {
            do {
                let hotels = try await SupabaseService.shared.fetchHotels(city: city)
                hotelsByCity[city] = hotels
            } catch {
                hotelsByCity[city] = []
            }
        }
        isLoading = false
    }
}

extension ParkingStatus {
    var sortOrder: Int {
        switch self {
        case .approved: return 0
        case .unknown: return 1
        case .unsuitable: return 2
        }
    }
}

#Preview {
    AccommodationView(prefilledStops: [
        RouteStop(type: .sleep, city: "Lyon", kmPosition: 750, description: "Overnachting Lyon")
    ])
}
