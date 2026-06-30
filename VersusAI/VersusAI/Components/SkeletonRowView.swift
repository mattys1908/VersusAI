import SwiftUI

struct SkeletonRowView: View {
    @State private var shimmer = false

    var body: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(shimmerColor)
                .frame(width: 48, height: 48)

            VStack(alignment: .leading, spacing: 8) {
                RoundedRectangle(cornerRadius: 4, style: .continuous)
                    .fill(shimmerColor)
                    .frame(width: 140, height: 14)

                RoundedRectangle(cornerRadius: 4, style: .continuous)
                    .fill(shimmerColor)
                    .frame(width: 90, height: 12)
            }

            Spacer()
        }
        .padding(12)
        .background(Color.versusSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .onAppear {
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                shimmer.toggle()
            }
        }
    }

    private var shimmerColor: Color {
        shimmer ? Color.white.opacity(0.12) : Color.white.opacity(0.05)
    }
}
