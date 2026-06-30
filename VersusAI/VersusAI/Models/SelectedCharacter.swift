import Foundation

/// Tracks a user-selected character for the Phase 2 battle setup flow.
struct SelectedCharacter: Identifiable, Hashable, Sendable {
    let character: Character

    var id: UUID { character.id }
}
