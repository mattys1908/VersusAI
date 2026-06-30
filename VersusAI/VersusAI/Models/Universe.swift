import SwiftUI

enum Universe: String, Codable, CaseIterable, Hashable {
    case marvel = "Marvel"
    case dc = "DC"
    case anime = "Anime"
    case game = "Game"
    case other = "Other"

    init(rawLabel: String) {
        switch rawLabel.lowercased() {
        case "marvel":
            self = .marvel
        case "dc":
            self = .dc
        case "anime":
            self = .anime
        case "game":
            self = .game
        default:
            self = .other
        }
    }

    var badgeColor: Color {
        switch self {
        case .marvel:
            return .versusAccentRed
        case .dc:
            return .versusAccentBlue
        case .anime:
            return Color(hex: "F59E0B")
        case .game:
            return Color(hex: "10B981")
        case .other:
            return .versusTextSecondary
        }
    }
}
