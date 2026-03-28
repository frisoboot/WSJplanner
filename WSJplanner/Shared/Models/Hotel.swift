import Foundation

struct Hotel: Codable, Identifiable {
    let id: UUID
    let name: String
    let city: String
    let countryCode: String
    let lat: Double
    let lng: Double
    let parkingStatus: ParkingStatus
    let parkingNotes: String?
    let bookingUrl: String?
    let wsyApproved: Bool
    let avgPrice: Int?

    enum CodingKeys: String, CodingKey {
        case id, name, city, lat, lng
        case countryCode = "country_code"
        case parkingStatus = "parking_status"
        case parkingNotes = "parking_notes"
        case bookingUrl = "booking_url"
        case wsyApproved = "wsy_approved"
        case avgPrice = "avg_price"
    }
}

enum ParkingStatus: String, Codable {
    case approved
    case unknown
    case unsuitable
}

struct HotelReview: Codable, Identifiable {
    let id: UUID
    let hotelId: UUID
    let driverId: UUID
    let parkingOk: Bool
    let note: String?
    let createdAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case hotelId = "hotel_id"
        case driverId = "driver_id"
        case parkingOk = "parking_ok"
        case note
        case createdAt = "created_at"
    }
}
