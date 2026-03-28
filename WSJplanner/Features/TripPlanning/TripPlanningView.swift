import SwiftUI

struct TripPlanningView: View {
    @State private var selectedRoute: Route?
    @State private var departureTime: DepartureTime = .vroeg
    @State private var isBusLoaded = true
    @State private var showSummary = false

    private let routes = LocalRoutes.all
    private let groupedRoutes: [(DestinationGroup, [Route])]

    init() {
        let grouped = Dictionary(grouping: LocalRoutes.all) { $0.destinationGroup }
        groupedRoutes = DestinationGroup.allCases.compactMap { group in
            guard let routes = grouped[group], !routes.isEmpty else { return nil }
            return (group, routes)
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Bestemming") {
                    ForEach(groupedRoutes, id: \.0) { group, routes in
                        let _ = group // Suppress unused warning
                        ForEach(routes) { route in
                            Button {
                                selectedRoute = route
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(route.destinationLabel)
                                            .font(.body)
                                            .foregroundColor(.primary)
                                        Text("\(route.kmTotal) km - \(route.nightsNeeded) nacht(en) - via \(route.via)")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    Spacer()
                                    if selectedRoute?.id == route.id {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundColor(.wsyOrange)
                                    }
                                    if route.ferryRequired {
                                        Image(systemName: "ferry.fill")
                                            .foregroundColor(.wsyBlue)
                                            .font(.caption)
                                    }
                                    if route.switzerlandWarning {
                                        Image(systemName: "exclamationmark.triangle.fill")
                                            .foregroundColor(.red)
                                            .font(.caption)
                                    }
                                }
                            }
                            .accessibilityLabel("\(route.destinationLabel), \(route.kmTotal) kilometer")
                        }
                    }
                }

                Section("Instellingen") {
                    Picker("Vertrektijd", selection: $departureTime) {
                        ForEach(DepartureTime.allCases, id: \.self) { time in
                            Text(time.label).tag(time)
                        }
                    }

                    Toggle("Bus is beladen", isOn: $isBusLoaded)
                        .tint(.wsyOrange)

                    HStack {
                        Image(systemName: "speedometer")
                            .foregroundColor(.wsyBlue)
                        Text("Max snelheid: \(isBusLoaded ? 110 : 130) km/h")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                Section {
                    Button {
                        if selectedRoute != nil {
                            showSummary = true
                        }
                    } label: {
                        HStack {
                            Spacer()
                            Label("Rit berekenen", systemImage: "arrow.triangle.turn.up.right.diamond.fill")
                                .font(.headline)
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding(.vertical, 8)
                    }
                    .listRowBackground(selectedRoute != nil ? Color.wsyOrange : Color.gray)
                    .disabled(selectedRoute == nil)
                    .accessibilityHint(selectedRoute == nil ? "Kies eerst een bestemming" : "Bereken de rit naar \(selectedRoute?.destinationLabel ?? "")")
                }
            }
            .navigationTitle("Rit plannen")
            .navigationDestination(isPresented: $showSummary) {
                if let route = selectedRoute {
                    TripSummaryView(route: route, isBusLoaded: isBusLoaded, departureTime: departureTime)
                }
            }
        }
    }
}

enum DepartureTime: String, CaseIterable {
    case vroeg = "vroeg"
    case midden = "midden"
    case avond = "avond"

    var label: String {
        switch self {
        case .vroeg: return "Vroeg (05:00)"
        case .midden: return "Midden (08:00)"
        case .avond: return "Avond (14:00)"
        }
    }

    var hour: Int {
        switch self {
        case .vroeg: return 5
        case .midden: return 8
        case .avond: return 14
        }
    }
}

#Preview {
    TripPlanningView()
}
