import SwiftUI

extension Color {
    static let versusBackground = Color(hex: "0A0A1A")
    static let versusSurface = Color(hex: "1A1A2E")
    static let versusAccentRed = Color(hex: "E63946")
    static let versusAccentBlue = Color(hex: "457B9D")
    static let versusTextPrimary = Color.white
    static let versusTextSecondary = Color(hex: "A0AEC0")

    init(hex: String) {
        let sanitized = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: sanitized).scanHexInt64(&int)

        let r, g, b: Double
        switch sanitized.count {
        case 6:
            r = Double((int >> 16) & 0xFF) / 255
            g = Double((int >> 8) & 0xFF) / 255
            b = Double(int & 0xFF) / 255
        default:
            r = 1
            g = 1
            b = 1
        }

        self.init(red: r, green: g, blue: b)
    }
}
