import SwiftUI

struct ParkingBadgeView: View {
    let status: ParkingStatus

    private var text: String {
        switch status {
        case .approved: return "PARKEREN OK"
        case .unknown: return "ONBEKEND"
        case .unsuitable: return "ONGESCHIKT"
        }
    }

    private var color: Color {
        switch status {
        case .approved: return .green
        case .unknown: return .orange
        case .unsuitable: return .red
        }
    }

    private var hint: String {
        switch status {
        case .approved: return "Parkeren bevestigd door WSY-chauffeur"
        case .unknown: return "Bel vooraf om parkeren te checken"
        case .unsuitable: return "Parkeergarage of slagboom onder 3 meter"
        }
    }

    var body: some View {
        Text(text)
            .font(.caption2.bold())
            .foregroundColor(color)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(color.opacity(0.15))
            .cornerRadius(8)
            .accessibilityLabel("Parkeerstatus: \(text)")
            .accessibilityHint(hint)
    }
}

#Preview {
    VStack(spacing: 10) {
        ParkingBadgeView(status: .approved)
        ParkingBadgeView(status: .unknown)
        ParkingBadgeView(status: .unsuitable)
    }
    .padding()
}
