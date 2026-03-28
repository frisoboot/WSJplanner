import Foundation

@MainActor
class SupabaseService {
    static let shared = SupabaseService()

    private let isConfigured: Bool

    private init() {
        isConfigured = Config.supabaseURL != "YOUR_SUPABASE_URL"
            && Config.supabaseAnonKey != "YOUR_SUPABASE_ANON_KEY"
    }

    func fetchRoutes() async throws -> [Route] {
        guard isConfigured else {
            return LocalRoutes.all
        }

        // TODO: Replace with actual Supabase client call when configured
        // let response = try await supabase.from("routes").select().execute()
        return LocalRoutes.all
    }

    func fetchHotels(city: String) async throws -> [Hotel] {
        guard isConfigured else {
            return LocalHotels.forCity(city)
        }

        // TODO: Replace with actual Supabase client call when configured
        return LocalHotels.forCity(city)
    }

    func submitHotelReview(_ review: HotelReview) async throws {
        guard isConfigured else {
            // Store locally when offline
            return
        }

        // TODO: Replace with actual Supabase client call when configured
    }
}
