import SwiftUI

struct SelectedCharacterCard: View {
    let character: Character
    var onClear: () -> Void

    var body: some View {
        HStack(spacing: 12) {
            AvatarView(name: character.name, imageUrl: character.imageUrl, size: 56)

            VStack(alignment: .leading, spacing: 4) {
                Text(character.name)
                    .font(VersusFont.headline())
                    .foregroundStyle(Color.versusTextPrimary)

                HStack(spacing: 8) {
                    UniverseBadge(universe: character.universeEnum)
                    Text(character.displayVersionLabel)
                        .font(VersusFont.caption())
                        .foregroundStyle(Color.versusTextSecondary)
                }
            }

            Spacer()

            Button(action: onClear) {
                Image(systemName: "xmark.circle.fill")
                    .font(.title3)
                    .foregroundStyle(Color.versusTextSecondary)
            }
            .buttonStyle(.plain)
        }
        .padding(14)
        .background(Color.versusSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(Color.versusAccentRed.opacity(0.35), lineWidth: 1)
        }
    }
}
