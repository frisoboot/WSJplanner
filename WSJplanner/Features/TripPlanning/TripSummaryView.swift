import SwiftUI

struct TripSummaryView: View {
    let route: Route
    let isBusLoaded: Bool
    let departureTime: DepartureTime

    @State private var navigateToHotels = false

    private var maxSpeed: Int { isBusLoaded ? 110 : 130 }
    private var driveTimeHours: Double { Double(route.kmTotal) / Double(maxSpeed) }
    private var maxExpenses: Double { Double(route.nightsNeeded) * 117.50 }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Warnings
                warningBanners

                // Title
                Text("Vierpolders \u{2192} \(route.destinationLabel)")
                    .font(.title2.bold())
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                // Speed banner
                speedBanner

                // Stats
                statsGrid

                // Route stops
                routeStopsSection

                // Hotel button
                hotelButton
            }
            .padding(.vertical)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Ritsamenvatting")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Warning Banners

    @ViewBuilder
    private var warningBanners: some View {
        if route.switzerlandWarning {
            BannerView(
                text: "NOOIT via Zwitserland met goederen! Rij via Mont Blanc of Oostenrijk.",
                icon: "xmark.octagon.fill",
                backgroundColor: .red
            )
        }

        if route.ferryRequired {
            BannerView(
                text: "Ferry nodig: vraag direct bij oprijden stroom aan voor de koeling.",
                icon: "exclamationmark.triangle.fill",
                backgroundColor: .orange
            )
        }
    }

    private var speedBanner: some View {
        BannerView(
            text: "Max snelheid: \(maxSpeed) km/h (\(isBusLoaded ? "beladen" : "leeg"))",
            icon: "speedometer",
            backgroundColor: .wsyBlue
        )
    }

    // MARK: - Stats Grid

    private var statsGrid: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2), spacing: 12) {
            StatBlock(title: "Afstand", value: "\(route.kmTotal)", unit: "km", icon: "road.lanes")
            StatBlock(title: "Rijtijd", value: String(format: "%.1f", driveTimeHours), unit: "uur", icon: "clock.fill")
            StatBlock(title: "Overnachtingen", value: "\(route.nightsNeeded)", unit: route.nightsNeeded == 1 ? "nacht" : "nachten", icon: "bed.double.fill")
            StatBlock(title: "Max onkosten", value: String(format: "%.0f", maxExpenses), unit: "euro", icon: "eurosign.circle.fill")
        }
        .padding(.horizontal)
    }

    // MARK: - Route Stops

    private var routeStopsSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Route stops")
                .font(.headline)
                .padding(.horizontal)
                .padding(.bottom, 8)

            ForEach(Array(route.stopCities.enumerated()), id: \.offset) { index, stop in
                RouteStopRow(stop: stop, isLast: index == route.stopCities.count - 1)
            }
        }
    }

    // MARK: - Hotel Button

    private var hotelButton: some View {
        NavigationLink {
            AccommodationView(prefilledStops: route.stopCities.filter { $0.type == .sleep })
        } label: {
            HStack {
                Spacer()
                Label("Bekijk hotels voor deze route", systemImage: "bed.double.fill")
                    .font(.headline)
                    .foregroundColor(.white)
                Spacer()
            }
            .padding()
            .background(Color.wsyOrange)
            .cornerRadius(12)
        }
        .padding(.horizontal)
        .accessibilityLabel("Bekijk hotels voor de stops op deze route")
    }
}

// MARK: - Supporting Views

struct BannerView: View {
    let text: String
    let icon: String
    let backgroundColor: Color

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title3)
            Text(text)
                .font(.subheadline.bold())
        }
        .foregroundColor(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(backgroundColor)
        .cornerRadius(10)
        .padding(.horizontal)
        .accessibilityElement(children: .combine)
    }
}

struct StatBlock: View {
    let title: String
    let value: String
    let unit: String
    let icon: String

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.wsyOrange)
            Text(value)
                .font(.title.bold())
            Text(unit)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(title)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(title): \(value) \(unit)")
    }
}

struct RouteStopRow: View {
    let stop: RouteStop
    let isLast: Bool

    private var circleColor: Color {
        switch stop.type {
        case .start: return .wsyBlue
        case .sleep: return .wsyOrange
        case .end: return .green
        case .warn: return .red
        }
    }

    private var circleLabel: String {
        switch stop.type {
        case .start: return "NL"
        case .sleep: return "ZZZ"
        case .end: return "ARR"
        case .warn: return "!"
        }
    }

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Timeline
            VStack(spacing: 0) {
                ZStack {
                    Circle()
                        .fill(circleColor)
                        .frame(width: 36, height: 36)
                    Text(circleLabel)
                        .font(.caption2.bold())
                        .foregroundColor(.white)
                }
                if !isLast {
                    Rectangle()
                        .fill(Color(.separator))
                        .frame(width: 2, height: 40)
                }
            }

            // Content
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(stop.city)
                        .font(stop.type == .warn ? .subheadline.bold() : .subheadline)
                        .foregroundColor(stop.type == .warn ? .red : .primary)
                    Spacer()
                    Text("\(stop.kmPosition) km")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Text(stop.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.top, 6)
        }
        .padding(.horizontal)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    NavigationStack {
        TripSummaryView(
            route: LocalRoutes.all[0],
            isBusLoaded: true,
            departureTime: .vroeg
        )
    }
}
