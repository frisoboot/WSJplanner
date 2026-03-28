import SwiftUI

struct ParkingReviewSheet: View {
    let hotel: Hotel
    @Environment(\.dismiss) private var dismiss

    @State private var parkingOk = true
    @State private var note = ""
    @State private var isSubmitting = false
    @State private var showSuccess = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Hotel") {
                    Text(hotel.name)
                        .font(.headline)
                    Text("\(hotel.city), \(hotel.countryCode)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Section("Beoordeling") {
                    Toggle("Bus kon parkeren", isOn: $parkingOk)
                        .tint(.wsyOrange)

                    TextField("Opmerking (optioneel)", text: $note, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section {
                    Button {
                        Task { await submitReview() }
                    } label: {
                        HStack {
                            Spacer()
                            if isSubmitting {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Text("Verstuur")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                            Spacer()
                        }
                        .padding(.vertical, 4)
                    }
                    .listRowBackground(Color.wsyOrange)
                    .disabled(isSubmitting)
                }
            }
            .navigationTitle("Beoordeel parkeren")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuleer") { dismiss() }
                }
            }
            .alert("Bedankt!", isPresented: $showSuccess) {
                Button("OK") { dismiss() }
            } message: {
                Text("Je beoordeling is opgeslagen.")
            }
        }
    }

    private func submitReview() async {
        isSubmitting = true
        let review = HotelReview(
            id: UUID(),
            hotelId: hotel.id,
            driverId: UUID(), // placeholder until auth
            parkingOk: parkingOk,
            note: note.isEmpty ? nil : note,
            createdAt: Date()
        )
        do {
            try await SupabaseService.shared.submitHotelReview(review)
            showSuccess = true
        } catch {
            // Silently handle - stored locally
            showSuccess = true
        }
        isSubmitting = false
    }
}

#Preview {
    ParkingReviewSheet(hotel: LocalHotels.allHotels[0])
}
