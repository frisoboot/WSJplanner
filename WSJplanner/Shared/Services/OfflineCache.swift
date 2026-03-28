import Foundation

@MainActor
class OfflineCache {
    static let shared = OfflineCache()

    private let routesKey = "cached_routes"
    private let hotelsKey = "cached_hotels"
    private let lastUpdatedKey = "cache_last_updated"

    var lastUpdated: Date? {
        UserDefaults.standard.object(forKey: lastUpdatedKey) as? Date
    }

    var lastUpdatedFormatted: String {
        guard let date = lastUpdated else { return "onbekend" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "nl_NL")
        return formatter.string(from: date)
    }

    func cacheRoutes(_ routes: [Route]) {
        if let data = try? JSONEncoder().encode(routes) {
            UserDefaults.standard.set(data, forKey: routesKey)
            UserDefaults.standard.set(Date(), forKey: lastUpdatedKey)
        }
    }

    func cachedRoutes() -> [Route]? {
        guard let data = UserDefaults.standard.data(forKey: routesKey) else { return nil }
        return try? JSONDecoder().decode([Route].self, from: data)
    }

    func cacheHotels(_ hotels: [Hotel], forCity city: String) {
        var allCached = cachedHotelsDict()
        allCached[city.lowercased()] = hotels
        if let data = try? JSONEncoder().encode(allCached) {
            UserDefaults.standard.set(data, forKey: hotelsKey)
        }
    }

    func cachedHotels(forCity city: String) -> [Hotel]? {
        cachedHotelsDict()[city.lowercased()]
    }

    private func cachedHotelsDict() -> [String: [Hotel]] {
        guard let data = UserDefaults.standard.data(forKey: hotelsKey) else { return [:] }
        return (try? JSONDecoder().decode([String: [Hotel]].self, from: data)) ?? [:]
    }
}
