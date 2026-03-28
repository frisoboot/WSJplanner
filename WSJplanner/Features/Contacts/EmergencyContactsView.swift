import SwiftUI

struct EmergencyContact: Identifiable {
    let id = UUID()
    let name: String
    let role: String
    let phone: String
    let isPreferred: Bool
}

struct EmergencyContactsView: View {
    private let contacts: [EmergencyContact] = [
        EmergencyContact(name: "Allianz Alarmcentrale", role: "Pech (voorkeur!)", phone: "+31205929292", isPreferred: true),
        EmergencyContact(name: "Julian Scholte", role: "Transport supervisor", phone: "+31626683764", isPreferred: false),
        EmergencyContact(name: "Mitchell Veerman", role: "Warehouse supervisor", phone: "+31657906328", isPreferred: false),
        EmergencyContact(name: "Maarten van Gorsel", role: "Directie", phone: "+31627280990", isPreferred: false),
        EmergencyContact(name: "WSY Kantoor", role: "Algemeen", phone: "+31102373856", isPreferred: false),
        EmergencyContact(name: "Mercedes 24H", role: "Pech", phone: "+3100800977777777", isPreferred: false),
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(contacts) { contact in
                        ContactCard(contact: contact)
                    }

                    // DKV info banner
                    HStack(spacing: 10) {
                        Image(systemName: "fuelpump.fill")
                            .font(.title3)
                        VStack(alignment: .leading, spacing: 2) {
                            Text("DKV-tankpas pincode: 9087")
                                .font(.subheadline.bold())
                            Text("Altijd goedkoopste diesel, nooit premium/V-Power/Excellium")
                                .font(.caption)
                        }
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.wsyBlue)
                    .cornerRadius(12)
                    .padding(.horizontal)
                    .padding(.top, 8)
                }
                .padding(.vertical)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Contacten")
        }
    }
}

struct ContactCard: View {
    let contact: EmergencyContact

    private var formattedPhone: String {
        let phone = contact.phone
        // Simple formatting for display
        if phone.hasPrefix("+3100800") {
            return "+31 00 800 9 777 77 77"
        }
        if phone.hasPrefix("+31") {
            let digits = phone.dropFirst(3)
            if digits.count == 9 {
                let idx1 = digits.index(digits.startIndex, offsetBy: 1)
                let idx3 = digits.index(digits.startIndex, offsetBy: 3)
                let idx5 = digits.index(digits.startIndex, offsetBy: 5)
                let idx7 = digits.index(digits.startIndex, offsetBy: 7)
                return "+31 \(digits[digits.startIndex..<idx1]) \(digits[idx1..<idx3]) \(digits[idx3..<idx5]) \(digits[idx5..<idx7]) \(digits[idx7...])"
            }
            if digits.count == 10 {
                let idx2 = digits.index(digits.startIndex, offsetBy: 2)
                let idx5 = digits.index(digits.startIndex, offsetBy: 5)
                let idx7 = digits.index(digits.startIndex, offsetBy: 7)
                return "+31 \(digits[digits.startIndex..<idx2]) \(digits[idx2..<idx5]) \(digits[idx5..<idx7]) \(digits[idx7...])"
            }
        }
        return phone
    }

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 8) {
                    Text(contact.name)
                        .font(.headline)
                    if contact.isPreferred {
                        Text("Voorkeur bij pech")
                            .font(.caption2.bold())
                            .foregroundColor(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.wsyOrange)
                            .cornerRadius(6)
                    }
                }
                Text(contact.role)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text(formattedPhone)
                    .font(.subheadline.monospacedDigit())
                    .foregroundColor(.wsyBlue)
            }

            Spacer()

            Button {
                if let url = URL(string: "tel://\(contact.phone)") {
                    UIApplication.shared.open(url)
                }
            } label: {
                Image(systemName: "phone.fill")
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 52, height: 52)
                    .background(contact.isPreferred ? Color.wsyOrange : Color.wsyBlue)
                    .cornerRadius(12)
            }
            .accessibilityLabel("Bel \(contact.name)")
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

#Preview {
    EmergencyContactsView()
}
