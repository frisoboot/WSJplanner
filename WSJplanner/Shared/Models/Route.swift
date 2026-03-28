import Foundation

struct Route: Codable, Identifiable {
    let id: UUID
    let destinationKey: String
    let destinationLabel: String
    let kmTotal: Int
    let nightsNeeded: Int
    let via: String
    let switzerlandWarning: Bool
    let ferryRequired: Bool
    let stopCities: [RouteStop]

    enum CodingKeys: String, CodingKey {
        case id
        case destinationKey = "destination_key"
        case destinationLabel = "destination_label"
        case kmTotal = "km_total"
        case nightsNeeded = "nights_needed"
        case via
        case switzerlandWarning = "switzerland_warning"
        case ferryRequired = "ferry_required"
        case stopCities = "stop_cities"
    }
}

struct RouteStop: Codable {
    let type: StopType
    let city: String
    let kmPosition: Int
    let description: String

    enum CodingKeys: String, CodingKey {
        case type, city
        case kmPosition = "km_position"
        case description
    }
}

enum StopType: String, Codable {
    case start, sleep, end, warn
}

enum DestinationGroup: String, CaseIterable {
    case zuidFrankrijk = "Zuid-Frankrijk"
    case spanje = "Spanje"
    case italie = "Italie"
    case kroatie = "Kroatie"
    case eilanden = "Eilanden"
}

extension Route {
    var destinationGroup: DestinationGroup {
        switch destinationKey {
        case "antibes", "monaco":
            return .zuidFrankrijk
        case "barcelona", "cartagena":
            return .spanje
        case "genua", "napels":
            return .italie
        case "dubrovnik":
            return .kroatie
        case "palma_mallorca", "corsica", "sardinie":
            return .eilanden
        default:
            return .zuidFrankrijk
        }
    }

    var maxSpeed: Int {
        110 // Default loaded; caller can override for unloaded (130)
    }

    var estimatedDriveTimeHours: Double {
        Double(kmTotal) / 90.0
    }

    var maxExpenses: Double {
        Double(nightsNeeded) * 117.50
    }
}
