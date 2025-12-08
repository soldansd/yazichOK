import Foundation

struct ReviewCollectionResponse: Codable {
    struct DataResponse: Codable {
        struct Collection: Codable {
            let id: UUID
            let name: String
            let total_words_for_review: Int
            let review_words: [ReviewWord]
        }
        let collection: Collection
    }
    let data: DataResponse
}

struct ReviewWord: Codable, Identifiable {
    let id: UUID
    let word: String
    let translation: String
    let example: String
}
