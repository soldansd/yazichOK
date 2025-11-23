//
//  WordGroup.swift
//  EnglishApp
//
//  Created by Claude on 15/11/2025.
//

import Foundation

struct WordGroup: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let createdAt: String
    let currentStreakDays: Int
    let imageUrl: String
    let learnedWords: Int
    let totalWords: Int

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case createdAt = "created_at"
        case currentStreakDays = "current_streak_days"
        case imageUrl = "image_url"
        case learnedWords = "learned_words"
        case totalWords = "total_words"
    }
}
