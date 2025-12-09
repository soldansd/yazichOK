//
//  FlashCardsViewModel.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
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
        isLoading = true
        errorMessage = nil
        Task {
            do {
                try await NetworkManager.shared.deleteGroup(id: group.id)
                await MainActor.run {
                    self.groups.removeAll { $0.id == group.id }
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
