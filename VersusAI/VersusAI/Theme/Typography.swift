import SwiftUI

enum VersusFont {
    static func title() -> Font {
        .system(.title2, design: .rounded, weight: .bold)
    }

    static func headline() -> Font {
        .system(.headline, design: .rounded, weight: .semibold)
    }

    static func body() -> Font {
        .system(.body, design: .default, weight: .regular)
    }

    static func caption() -> Font {
        .system(.caption, design: .default, weight: .medium)
    }
}
