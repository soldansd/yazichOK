//
//  FlashCardsViewModel.swift
//  EnglishApp
//
//  Created by Claude on 15/11/2025.
//

import Foundation
import SwiftUI

class FlashCardsViewModel: ObservableObject {
    @Published var groups: [WordGroup] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    func loadGroups() {
        isLoading = true
        errorMessage = nil
        Task {
            do {
                let fetchedGroups = try await NetworkManager.shared.getGroups()
                await MainActor.run {
                    self.groups = fetchedGroups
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

    // Placeholder for potential future API
    func deleteGroup(_ group: WordGroup) {
        // Not implemented: Should call NetworkManager to delete group on server if required
        // This function currently does nothing as server-side deletion is not specified yet
    }
}
