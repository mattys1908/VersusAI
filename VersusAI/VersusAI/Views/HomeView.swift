import SwiftUI

struct HomeView: View {
    @StateObject private var searchViewModel = SearchViewModel()
    @State private var activeSearchResult: CharacterSearchResult?
    @State private var selectedCharacter: Character?

    var body: some View {
        NavigationStack {
            ZStack {
                Color.versusBackground.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        header

                        if let selectedCharacter {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Selected")
                                    .font(VersusFont.caption())
                                    .foregroundStyle(Color.versusTextSecondary)

                                SelectedCharacterCard(character: selectedCharacter) {
                                    self.selectedCharacter = nil
                                }
                            }
                            .transition(.opacity.combined(with: .move(edge: .top)))
                        }

                        SearchView(viewModel: searchViewModel) { result in
                            activeSearchResult = result
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
                }
            }
            .navigationBarHidden(true)
        }
        .sheet(item: $activeSearchResult) { result in
            VersionPickerSheet(
                viewModel: VersionPickerViewModel(searchResult: result)
            ) { character in
                selectedCharacter = character
                searchViewModel.clear()
            }
        }
        .animation(.spring(response: 0.35, dampingFraction: 0.86), value: selectedCharacter?.id)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                Text("⚔️")
                    .font(.title)
                Text("VersusAI")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.versusTextPrimary)
            }

            Text("Any Character. Any Universe. Who Wins?")
                .font(VersusFont.caption())
                .foregroundStyle(Color.versusTextSecondary)
        }
        .padding(.top, 8)
    }
}
