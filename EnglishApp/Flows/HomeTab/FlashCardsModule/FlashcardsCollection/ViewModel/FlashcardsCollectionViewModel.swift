//
//  FlashcardsCollectionViewModel.swift
//  EnglishApp
//
//  Created by Daniil on 23/11/2025.
//

import Foundation

class FlashcardsCollectionViewModel: ObservableObject {
    @Published var collectionName: String = ""
    @Published var totalWords: Int = 0
    @Published var userWords: [UserWord] = []
    @Published var aiSuggestions: [AISuggestionWord] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    let groupID: UUID

    init(groupID: UUID) {
        self.groupID = groupID
        loadCollectionDetail()
    }

    func loadCollectionDetail() {
        isLoading = true
        errorMessage = nil
        Task {
            do {
                let collectionData = try await NetworkManager.shared.fetchCollectionDetail(id: groupID)
                await MainActor.run {
                    self.collectionName = collectionData.name
                    self.totalWords = collectionData.totalWords
                    self.userWords = collectionData.userWords
                    self.aiSuggestions = collectionData.aiSuggestions
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
}
