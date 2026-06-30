import Foundation
import Supabase

enum CharacterServiceError: LocalizedError {
    case notConfigured
    case invalidResponse

    var errorDescription: String? {
        switch self {
        case .notConfigured:
            return "Supabase is not configured. Add your project URL and anon key in Config/Secrets.swift."
        case .invalidResponse:
            return "Could not read character data from the server."
        }
    }
}

enum CharacterService {
    private static var client: SupabaseClient {
        SupabaseService.shared.client
    }

    static var isConfigured: Bool {
        Secrets.supabaseURL != "https://YOUR_PROJECT.supabase.co"
            && Secrets.supabaseAnonKey != "YOUR_SUPABASE_ANON_KEY"
    }

    /// Live search with deduplication by name + universe.
    static func search(query: String) async throws -> [CharacterSearchResult] {
        guard isConfigured else { throw CharacterServiceError.notConfigured }

        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count >= 2 else { return [] }

        let pattern = "%\(trimmed)%"

        let rows: [Character] = try await client
            .from("characters")
            .select()
            .or("name.ilike.\(pattern),search_aliases.cs.{\(trimmed.lowercased())}")
            .limit(50)
            .execute()
            .value

        return aggregateSearchResults(from: rows)
    }

    /// All versions for a given character identity.
    static func versions(name: String, universe: String) async throws -> [Character] {
        guard isConfigured else { throw CharacterServiceError.notConfigured }

        let rows: [Character] = try await client
            .from("characters")
            .select()
            .eq("name", value: name)
            .eq("universe", value: universe)
            .execute()
            .value

        return rows.sorted { lhs, rhs in
            if lhs.isComposite != rhs.isComposite {
                return lhs.isComposite
            }
            return (lhs.versionLabel ?? "") < (rhs.versionLabel ?? "")
        }
    }

    static func getById(_ id: UUID) async throws -> Character? {
        guard isConfigured else { throw CharacterServiceError.notConfigured }

        let rows: [Character] = try await client
            .from("characters")
            .select()
            .eq("id", value: id.uuidString)
            .limit(1)
            .execute()
            .value

        return rows.first
    }

    private static func aggregateSearchResults(from rows: [Character]) -> [CharacterSearchResult] {
        let grouped = Dictionary(grouping: rows) { row in
            CharacterSearchResult.makeID(name: row.name, universe: row.universe)
        }

        return grouped.map { key, characters in
            let first = characters.first!
            let thumbnail = characters.compactMap(\.imageUrl).first
            return CharacterSearchResult(
                id: key,
                name: first.name,
                universe: first.universe,
                thumbnailUrl: thumbnail,
                versionCount: characters.count
            )
        }
        .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
    }
}
