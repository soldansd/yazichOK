import SwiftUI

struct FlashcardsCollectionScreen: View {
    @EnvironmentObject var coordinator: HomeCoordinator
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    @StateObject private var viewModel: FlashcardsCollectionViewModel

    private let modeItems = [
        (title: "Memorise", systemImage: "lightbulb"),
        (title: "Test", systemImage: "checkmark"),
        (title: "Listening", systemImage: "ear"),
        (title: "Practice", systemImage: "pencil"),
    ]

    // Predefined array of possible colors for user word icons
    private let wordColors: [Color] = [
        .red, .purple, .orange, .blue, .green, .yellow, .pink, .cyan, .teal, .indigo
    ]

    init(groupID: UUID) {
        _viewModel = StateObject(wrappedValue: FlashcardsCollectionViewModel(groupID: groupID))
    }

    var body: some View {
        ZStack {
            Rectangle().fill(colorPaletteManager.palette.background).ignoresSafeArea()
            if viewModel.isLoading {
                ProgressView("Loading group...")
            } else if let error = viewModel.errorMessage {
                VStack(spacing: 20) {
                    Text("Failed to load group")
                        .foregroundStyle(.red)
                    Text(error)
                        .foregroundStyle(.secondary)
                    Button("Retry") { viewModel.loadCollectionDetail() }
                        .padding(.top, 8)
                }.padding()
            } else {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 32) {
                        Text(viewModel.collectionName)
                            .font(.largeTitle).bold()
                            .padding(.top, 12)
                            .padding(.horizontal)
                        // MODES SECTION
                        VStack(alignment: .leading) {
                            Text("Modes")
                                .font(.title3).bold()
                                .padding(.leading)
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                                ForEach(modeItems, id: \.title) { mode in
                                    HStack(spacing: 12) {
                                        Image(systemName: mode.systemImage)
                                            .font(.title2)
                                            .foregroundStyle(.darkPurple)
                                        Text(mode.title)
                                            .font(.headline)
                                            .foregroundStyle(.primary)
                                    }
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 200)
                                    .background(.white)
                                    .cornerRadius(10)
                                    .shadow(radius: 2, y: 1)
                                    .onTapGesture {
                                        if mode.title == "Memorise" {
                                            coordinator.push(.memoriseWords(groupID: viewModel.groupID))
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                        // USER WORDS SECTION
                        VStack(alignment: .leading, spacing: 12) {
                            Text("User words")
                                .font(.title3).bold()
                                .padding(.leading)
                            LazyVStack(spacing: 12, pinnedViews: []) {
                                ForEach(Array(viewModel.userWords.enumerated()), id: \.element.id) { (index, word) in
                                    HStack {
                                        // Colored icon with first two letters
                                        RoundedRectangle(cornerRadius: 10, style: .continuous)
                                            .fill(wordColors[index % wordColors.count])
                                            .frame(width: 44, height: 44)
                                            .overlay(
                                                Text(word.word.prefix(2).uppercased())
                                                    .font(.system(size: 18, weight: .bold))
                                                    .foregroundColor(.white)
                                            )
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(word.word)
                                                .font(.headline)

                                            if !word.example.isEmpty {
                                                Text(word.example)
                                                    .italic()
                                                    .font(.caption)
                                                    .foregroundStyle(.gray)
                                            }
                                        }
                                        Spacer()
                                        VStack(alignment: .trailing) {
                                            Text("Review: \(word.reviewCount)")
                                                .font(.caption2)
                                                .foregroundStyle(.gray)
                                            // Removed nextReviewDate for clarity as asked before
                                        }
                                    }
                                    .padding(.vertical, 8)
                                    .padding(.horizontal)
                                    .background(.white)
                                    .cornerRadius(10)
                                    .shadow(radius: 1, y: 1)
                                }
                            }
                            .padding(.horizontal)
                        }
                        // AI SUGGESTIONS SECTION
                        VStack(alignment: .leading, spacing: 12) {
                            Text("AI suggested words")
                                .font(.title3).bold()
                                .padding(.leading)
                            LazyVStack(spacing: 12) {
                                ForEach(Array(viewModel.aiSuggestions.enumerated()), id: \.element.id) { (index, aiWord) in
                                    HStack(alignment: .top, spacing: 10) {
                                        RoundedRectangle(cornerRadius: 2, style: .continuous)
                                            .fill(wordColors[index % wordColors.count])
                                            .frame(width: 4, height: 44)
  
                                        VStack(alignment: .leading) {
                                            Text(aiWord.word)
                                                .font(.headline)
                                            Text(aiWord.translation)
                                                .font(.subheadline)
                                                .foregroundStyle(.secondary)
                                        }
                                        Spacer()
                                        Text(aiWord.reason)
                                            .font(.caption)
                                            .foregroundStyle(.gray)
                                            .multilineTextAlignment(.trailing)
                                            .frame(maxWidth: 160, alignment: .trailing)
                                    }
                                    .padding(.vertical, 8)
                                    .padding(.horizontal)
                                    .background(.white)
                                    .cornerRadius(10)
                                    .shadow(radius: 1, y: 1)
                                }
                            }
                            .padding(.horizontal)
                        }
                        Spacer(minLength: 60)
                    }
                    .padding(.bottom, 16)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Image(systemName: "plus")
                    .onTapGesture {
                        coordinator.push(.addNewWord(groupID: viewModel.groupID))
                    }
            }
        }
    }
}

#Preview {
    FlashcardsCollectionScreen(groupID: UUID())
}
