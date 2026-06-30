import SwiftUI

struct UniverseBadge: View {
    let universe: Universe
    var label: String?

    var body: some View {
        Text(label ?? universe.rawValue)
            .font(VersusFont.caption())
            .foregroundStyle(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(universe.badgeColor.opacity(0.85))
            .clipShape(Capsule())
    }
}
