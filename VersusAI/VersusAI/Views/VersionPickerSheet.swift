import SwiftUI

struct VersionPickerSheet: View {
    @ObservedObject var viewModel: VersionPickerViewModel
    var onSelect: (Character) -> Void

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color.versusBackground.ignoresSafeArea()

                Group {
                    if viewModel.isLoading {
                        ProgressView("Loading versions...")
                            .tint(Color.versusAccentRed)
                            .foregroundStyle(Color.versusTextPrimary)
                    } else if let errorMessage = viewModel.errorMessage {
                        errorView(message: errorMessage)
                    } else {
                        versionList
                    }
                }
            }
            .navigationTitle(viewModel.searchResult.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundStyle(Color.versusTextSecondary)
                }
            }
            .toolbarBackground(Color.versusBackground, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .task {
            await viewModel.loadVersions()
        }
    }

    private var versionList: some View {
        VStack(spacing: 0) {
            HStack {
                UniverseBadge(universe: viewModel.searchResult.universeEnum)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 12)

            ScrollView {
                VStack(spacing: 10) {
                    ForEach(viewModel.versions) { version in
                        versionRow(version)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
            }

            Button {
                guard let selected = viewModel.selectedVersion else { return }
                let generator = UIImpactFeedbackGenerator(style: .light)
                generator.impactOccurred()
                onSelect(selected)
                dismiss()
            } label: {
                Text("Select Version")
                    .font(VersusFont.headline())
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(viewModel.selectedVersion == nil ? Color.gray.opacity(0.4) : Color.versusAccentRed)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .disabled(viewModel.selectedVersion == nil)
            .padding(16)
        }
    }

    private func versionRow(_ version: Character) -> some View {
        let isSelected = viewModel.selectedVersion?.id == version.id

        return Button {
            viewModel.selectedVersion = version
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(version.displayVersionLabel)
                        .font(VersusFont.headline())
                        .foregroundStyle(Color.versusTextPrimary)

                    Text(version.isComposite ? "Peak across all canon versions" : "Specific canon version")
                        .font(VersusFont.caption())
                        .foregroundStyle(Color.versusTextSecondary)
                }

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(Color.versusAccentRed)
                }
            }
            .padding(14)
            .background(Color.versusSurface)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(isSelected ? Color.versusAccentRed : Color.clear, lineWidth: 2)
            }
        }
        .buttonStyle(.plain)
    }

    private func errorView(message: String) -> some View {
        VStack(spacing: 12) {
            Text(message)
                .font(VersusFont.body())
                .foregroundStyle(Color.versusTextSecondary)
                .multilineTextAlignment(.center)

            Button("Retry") {
                viewModel.retry()
            }
            .foregroundStyle(Color.versusAccentRed)
        }
        .padding()
    }
}
