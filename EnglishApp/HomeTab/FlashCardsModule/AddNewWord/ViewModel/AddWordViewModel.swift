//
//  AddWordViewModel.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import Foundation
import SwiftUI
import FoundationModels

class AddWordViewModel: ObservableObject {
    @Published var word = ""
    @Published var translation = ""
    @Published var exampleSentence = ""
    @Published var isLoading = false
    @Published var isGenerating = false
    
    private let groupID: UUID
    
    init(groupID: UUID) {
        self.groupID = groupID
    }

    var isValid: Bool {
        !word.isEmpty && !translation.isEmpty
    }

    func saveCard() {
        guard isValid else { return }
        let wordToSave = FlashCardWord(
            example: exampleSentence,
            translation: translation,
            word: word
        )
        isLoading = true
        Task {
            do {
                try await NetworkManager.shared.uploadWord(wordToSave, toGroup: groupID)
                await MainActor.run {
                    self.clearForm()
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                }
            }
        }
    }
    
    func generateExampleSentence() async throws {
        isGenerating = true
        let session = LanguageModelSession()
        let prompt = """
        Generate one short English sentence using the word \(word). The sentence should be simple, clear, and easy to understand, suitable for a learner’s vocabulary practice. The word \(word) must be naturally included and make sense in the context of the sentence. Do not use more than one sentence, and do not include definitions, explanations, or extra text.
        """
        let stream = session.streamResponse(to: prompt)
        
        for try await partial in stream {
            exampleSentence = partial.content
        }
        isGenerating = false
    }

    func clearForm() {
        word = ""
        translation = ""
        exampleSentence = ""
    }
}
