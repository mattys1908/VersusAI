import Foundation
import Supabase

enum SupabaseService {
    static let shared = SupabaseServiceImpl()
}

final class SupabaseServiceImpl: @unchecked Sendable {
    let client: SupabaseClient

    init() {
        client = SupabaseClient(
            supabaseURL: AppConfig.supabaseURL,
            supabaseKey: AppConfig.supabaseAnonKey
        )
    }

    /// Phase 2 — battle analysis via Edge Function (stubbed for Phase 1).
    func triggerBattleAnalysis(characterAId: UUID, characterBId: UUID) async throws -> BattleCard {
        _ = (characterAId, characterBId)
        throw NSError(
            domain: "VersusAI",
            code: 0,
            userInfo: [NSLocalizedDescriptionKey: "Battle analysis ships in Phase 2."]
        )
    }
}
