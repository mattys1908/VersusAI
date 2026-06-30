import SwiftUI

struct CharacterRowView: View {
    let result: CharacterSearchResult
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                AvatarView(name: result.name, imageUrl: result.thumbnailUrl)

                VStack(alignment: .leading, spacing: 4) {
                    Text(result.name)
                        .font(VersusFont.headline())
                        .foregroundStyle(Color.versusTextPrimary)

                    HStack(spacing: 8) {
                        UniverseBadge(universe: result.universeEnum)

                        Text("\(result.versionCount) version\(result.versionCount == 1 ? "" : "s")")
                            .font(VersusFont.caption())
                            .foregroundStyle(Color.versusTextSecondary)
                    }
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color.versusTextSecondary)
            }
            .padding(12)
            .background(Color.versusSurface)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}
