//
//  MemoriseViewModel.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import Foundation
import SwiftUI

class MemoriseViewModel: ObservableObject {
    @Published var reviewCollection: ReviewCollectionResponse.DataResponse.Collection?
    @Published var words: [ReviewWord] = []
    @Published var currentIndex: Int = 0
    @Published var showingStatistics = false
    @Published var isLoading = false

    let groupID: UUID
    private var startTime = Date()
    @Published var elapsedTime: TimeInterval = 0
    private var timer: Timer?
    
    init(groupID: UUID) {
        self.groupID = groupID
    }

    @MainActor
    func fetchWords() async {
        isLoading = true
        do {
            let collection = try await NetworkManager.shared.fetchReviewCollection(groupID: groupID)
            self.reviewCollection = collection
            self.words = collection.review_words
            self.currentIndex = 0
            self.showingStatistics = words.isEmpty
            self.startTime = Date()
            self.startTimer()
        } catch {
            self.words = []
            self.reviewCollection = nil
            self.showingStatistics = true
        }
        isLoading = false
    }

    var remainingCards: Int {
        max(words.count - currentIndex, 0)
    }
    var currentCard: ReviewWord? {
        guard words.indices.contains(currentIndex) else { return nil }
        return words[currentIndex]
    }

    func markAsKnown() {
        advanceToNext()
    }
    func markAsUnknown() {
        advanceToNext()
    }
    private func advanceToNext() {
        if currentIndex + 1 >= words.count {
            showingStatistics = true
            stopTimer()
        } else {
            currentIndex += 1
        }
    }

    func restartSession() {
        currentIndex = 0
        showingStatistics = false
        startTime = Date()
        startTimer()
    }

    var formattedTime: String {
        let elapsed = (showingStatistics ? elapsedTime : Date().timeIntervalSince(startTime))
        let minutes = Int(elapsed) / 60
        let seconds = Int(elapsed) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self = self, !self.showingStatistics else { return }
            self.elapsedTime = Date().timeIntervalSince(self.startTime)
        }
    }
    private func stopTimer() { timer?.invalidate() }
}
