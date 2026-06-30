import SwiftUI

struct SearchView: View {
    @ObservedObject var viewModel: SearchViewModel
    var onSelectResult: (CharacterSearchResult) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            SearchBarView(text: Binding(
                get: { viewModel.query },
                set: { viewModel.onQueryChanged($0) }
            ))

            if let errorMessage = viewModel.errorMessage {
                errorBanner(message: errorMessage)
            }

            if viewModel.isLoading {
                VStack(spacing: 10) {
                    ForEach(0..<4, id: \.self) { _ in
                        SkeletonRowView()
                    }
                }
                .transition(.opacity)
            } else if viewModel.query.count >= 2, viewModel.results.isEmpty, viewModel.errorMessage == nil {
                emptyState
            } else if !viewModel.results.isEmpty {
                resultsList
            } else {
                searchHint
            }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.86), value: viewModel.results.count)
        .animation(.easeInOut(duration: 0.2), value: viewModel.isLoading)
    }

    private var resultsList: some View {
        VStack(spacing: 10) {
            ForEach(viewModel.results) { result in
                CharacterRowView(result: result) {
                    onSelectResult(result)
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 8) {
            Text("No characters found")
                .font(VersusFont.headline())
                .foregroundStyle(Color.versusTextPrimary)
            Text("Try \"Goku\", \"Batman\", or \"Master Chief\"")
                .font(VersusFont.caption())
                .foregroundStyle(Color.versusTextSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
    }

    private var searchHint: some View {
        VStack(spacing: 8) {
            Image(systemName: "bolt.fill")
                .font(.title2)
                .foregroundStyle(Color.versusAccentRed)
            Text("Any character. Any universe.")
                .font(VersusFont.headline())
                .foregroundStyle(Color.versusTextPrimary)
            Text("Type at least 2 characters to search")
                .font(VersusFont.caption())
                .foregroundStyle(Color.versusTextSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 36)
    }

    private func errorBanner(message: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(Color.versusAccentRed)

            VStack(alignment: .leading, spacing: 8) {
                Text(message)
                    .font(VersusFont.caption())
                    .foregroundStyle(Color.versusTextPrimary)

                Button("Retry") {
                    viewModel.retrySearch()
                }
                .font(VersusFont.caption())
                .foregroundStyle(Color.versusAccentRed)
            }

            Spacer()
        }
        .padding(12)
        .background(Color.versusSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}
