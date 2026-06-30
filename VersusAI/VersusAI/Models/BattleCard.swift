import Foundation

/// Battle analysis models — used in Phase 2. Defined now to keep the model layer stable.
struct BattleCard: Codable, Hashable, Sendable {
    let characterA: CharacterAnalysis
    let characterB: CharacterAnalysis
    let winProbabilityA: Int
    let verdict: String
    let confidence: String
    let keyFactor: String

    enum CodingKeys: String, CodingKey {
        case characterA = "character_a"
        case characterB = "character_b"
        case winProbabilityA = "win_probability_a"
        case verdict
        case confidence
        case keyFactor = "key_factor"
    }
}

struct CharacterAnalysis: Codable, Hashable, Sendable {
    let powerStats: PowerStats
    let strengths: [String]
    let weaknesses: [String]
    let notableFeats: [String]
    let summary: String

    enum CodingKeys: String, CodingKey {
        case powerStats = "power_stats"
        case strengths
        case weaknesses
        case notableFeats = "notable_feats"
        case summary
    }
}

struct PowerStats: Codable, Hashable, Sendable {
    let strength: Int
    let speed: Int
    let intelligence: Int
    let durability: Int
    let special: Int
}
