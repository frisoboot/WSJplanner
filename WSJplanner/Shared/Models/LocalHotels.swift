import Foundation

enum LocalHotels {
    static func forCity(_ city: String) -> [Hotel] {
        let key = city.lowercased()
        return allHotels.filter { $0.city.lowercased() == key }
    }

    static let allHotels: [Hotel] = [
        // Lyon
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000001")!,
              name: "Ibis Budget Lyon Est Chaponnay", city: "Lyon", countryCode: "FR",
              lat: 45.6267, lng: 4.9417,
              parkingStatus: .approved, parkingNotes: "Groot gratis parkeerterrein, bus past makkelijk",
              bookingUrl: nil, wsyApproved: true, avgPrice: 55),
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000002")!,
              name: "Premiere Classe Lyon Est - Saint Quentin Fallavier", city: "Lyon", countryCode: "FR",
              lat: 45.6369, lng: 5.1042,
              parkingStatus: .approved, parkingNotes: "Parkeerterrein achter hotel, ruimte genoeg",
              bookingUrl: nil, wsyApproved: true, avgPrice: 45),
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000003")!,
              name: "B&B Hotel Lyon Sud Etats-Unis", city: "Lyon", countryCode: "FR",
              lat: 45.7236, lng: 4.8518,
              parkingStatus: .unknown, parkingNotes: nil,
              bookingUrl: nil, wsyApproved: false, avgPrice: 62),

        // Perpignan
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000004")!,
              name: "Ibis Budget Perpignan Sud", city: "Perpignan", countryCode: "FR",
              lat: 42.6612, lng: 2.9093,
              parkingStatus: .approved, parkingNotes: "Open parkeerterrein, bus geen probleem",
              bookingUrl: nil, wsyApproved: true, avgPrice: 48),
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000005")!,
              name: "Premiere Classe Perpignan Sud", city: "Perpignan", countryCode: "FR",
              lat: 42.6589, lng: 2.9078,
              parkingStatus: .approved, parkingNotes: "Gratis parkeren naast hotel",
              bookingUrl: nil, wsyApproved: true, avgPrice: 42),

        // Munchen
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000006")!,
              name: "Ibis Munchen City Ost", city: "Munchen", countryCode: "DE",
              lat: 48.1266, lng: 11.6319,
              parkingStatus: .unknown, parkingNotes: nil,
              bookingUrl: nil, wsyApproved: false, avgPrice: 75),
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000007")!,
              name: "B&B Hotel Munchen-Messe", city: "Munchen", countryCode: "DE",
              lat: 48.1261, lng: 11.6941,
              parkingStatus: .approved, parkingNotes: "Open parkeerplaats, let op hoogte 3.2m",
              bookingUrl: nil, wsyApproved: true, avgPrice: 72),

        // Zagreb
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000008")!,
              name: "Hotel Zonar Zagreb", city: "Zagreb", countryCode: "HR",
              lat: 45.8003, lng: 15.9708,
              parkingStatus: .approved, parkingNotes: "Gratis parkeren naast hotel, open terrein",
              bookingUrl: nil, wsyApproved: true, avgPrice: 55),

        // Florence
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000009")!,
              name: "B&B Hotel Firenze Nuovo Palazzo di Giustizia", city: "Florence", countryCode: "IT",
              lat: 43.7814, lng: 11.2292,
              parkingStatus: .unknown, parkingNotes: nil,
              bookingUrl: nil, wsyApproved: false, avgPrice: 68),
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000010")!,
              name: "Ibis Firenze Prato Est", city: "Florence", countryCode: "IT",
              lat: 43.8567, lng: 11.1267,
              parkingStatus: .approved, parkingNotes: "Groot parkeerterrein, bus past prima",
              bookingUrl: nil, wsyApproved: true, avgPrice: 60),

        // Valencia
        Hotel(id: UUID(uuidString: "10000001-0000-0000-0000-000000000011")!,
              name: "Ibis Budget Valencia Aeropuerto", city: "Valencia", countryCode: "ES",
              lat: 39.4862, lng: -0.4756,
              parkingStatus: .approved, parkingNotes: "Open parkeerterrein gratis",
              bookingUrl: nil, wsyApproved: true, avgPrice: 45)
    ]
}
