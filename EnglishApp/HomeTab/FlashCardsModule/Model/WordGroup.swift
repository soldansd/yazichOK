//
//  WordGroup.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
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

struct UserWord: Identifiable, Codable, Hashable {
    let id: UUID
    let word: String
    let translation: String
    let example: String
    let nextReviewDate: String
    let reviewCount: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case word
        case translation
        case example
        case nextReviewDate = "next_review_date"
        case reviewCount = "review_count"
    }
}

struct AISuggestionWord: Codable, Hashable, Identifiable {
    var id: String { word + translation }
    let word: String
    let translation: String
    let reason: String
}

struct FlashcardsCollectionDetailDTO: Codable {
    struct CollectionData: Codable {
        let id: UUID
        let name: String
        let totalWords: Int
        let userWords: [UserWord]
        let aiSuggestions: [AISuggestionWord]
        
        enum CodingKeys: String, CodingKey {
            case id, name
            case totalWords = "total_words"
            case userWords = "user_words"
            case aiSuggestions = "ai_suggestions"
        }
    }
    
    let data: CollectionResponse
    
    struct CollectionResponse: Codable {
        let collection: CollectionData
    }
}
