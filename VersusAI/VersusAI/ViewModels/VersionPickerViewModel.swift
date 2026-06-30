import Foundation

@MainActor
final class VersionPickerViewModel: ObservableObject {
    @Published private(set) var versions: [Character] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?
    @Published var selectedVersion: Character?

    let searchResult: CharacterSearchResult

    init(searchResult: CharacterSearchResult) {
        self.searchResult = searchResult
    }

    func loadVersions() async {
        isLoading = true
        errorMessage = nil

        do {
            versions = try await CharacterService.versions(
                name: searchResult.name,
                universe: searchResult.universe
            )
            selectedVersion = versions.first(where: \.isComposite) ?? versions.first
        } catch {
            versions = []
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func retry() {
        Task { await loadVersions() }
    }
}
