import Foundation

struct Character: Codable, Identifiable, Hashable, Sendable {
    let id: UUID
    let name: String
    let universe: String
    let versionType: String
    let versionLabel: String?
    let imageUrl: String?
    let searchAliases: [String]

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case universe
        case versionType = "version_type"
        case versionLabel = "version_label"
        case imageUrl = "image_url"
        case searchAliases = "search_aliases"
    }

    var universeEnum: Universe {
        Universe(rawLabel: universe)
    }

    var displayVersionLabel: String {
        if versionType == "composite" {
            return versionLabel ?? "Composite (All Versions)"
        }
        return versionLabel ?? "Specific Version"
    }

    var isComposite: Bool {
        versionType == "composite"
    }
}

struct CharacterSearchResult: Identifiable, Hashable, Sendable {
    let id: String
    let name: String
    let universe: String
    let thumbnailUrl: String?
    let versionCount: Int

    var universeEnum: Universe {
        Universe(rawLabel: universe)
    }

    static func makeID(name: String, universe: String) -> String {
        "\(name.lowercased())|\(universe.lowercased())"
    }
}
