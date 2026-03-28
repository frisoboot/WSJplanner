import SwiftUI

struct OfflineBanner: View {
    let lastUpdated: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "wifi.slash")
                .font(.caption)
            Text("Offline - gegevens van \(lastUpdated)")
                .font(.caption)
        }
        .foregroundColor(.white)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 6)
        .background(Color.gray)
    }
}

#Preview {
    OfflineBanner(lastUpdated: "28 mrt 2026 om 14:30")
}
