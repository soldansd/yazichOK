//
//  NetworkManager.swift
//  EnglishApp
//
//  Created by Даниил Соловьев on 03/04/2025.
//

import Foundation
import Alamofire

final class NetworkManager {
    
    static let shared = NetworkManager()
    
    private let baseURL = "https://speech-processing-service-production.up.railway.app"
    
    private init() {}
    
    func getTopics() async throws -> [TopicDTO] {
        let response = await AF.request("\(baseURL)/topics").serializingData().response
        
        let topicsResponse = try await decodeResponse(response, successType: TopicsResponse.self)
        return topicsResponse.data.topics
    }
    
    func getRecordingSession(id: Int) async throws -> RecordingSessionDTO {
        let topicID = TopicID(id: id)
        
        let response = await AF.request(
            "\(baseURL)/sessions",
            method: .post,
            parameters: topicID,
            encoder: JSONParameterEncoder.default
        ).serializingData().response
        
        let sessionResponse = try await decodeResponse(response, successType: SessionResponse.self)
        return sessionResponse.data.session
    }
    
    func uploadAudioFile(fileURL: URL, sessionID: UUID, questionID: Int) async throws {
        
        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in

            AF.upload(multipartFormData: { multipartFormData in
                multipartFormData.append(fileURL, withName: "answer", fileName: fileURL.lastPathComponent, mimeType: "audio/m4a")
                multipartFormData.append(Data("\(questionID)".utf8), withName: "questionID")
            }, to: "\(baseURL)/sessions/\(sessionID)/answer", method: .post)
            .uploadProgress { progress in
                let progressPercentage = progress.fractionCompleted * 100
                print(String(format: "Upload Progress: %.2f%%", progressPercentage))
            }
            .response { response in
                if let error = response.error {
                    print("File upload error: \(error.localizedDescription)")
                    continuation.resume(throwing: error)
                } else if let statusCode = response.response?.statusCode, (200...299).contains(statusCode) {
                    print("File uploaded successfully.")
                    continuation.resume()
                } else {
                    let error = NSError(domain: "UploadError", code: response.response?.statusCode ?? 500, userInfo: nil)
                    continuation.resume(throwing: error)
                }
            }
        }
    }
    
    func uploadWordsGroup(name: String, imageData: Data) async throws {
        try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
            AF.upload(multipartFormData: { multipartFormData in
                multipartFormData.append(Data(name.utf8), withName: "name")
                multipartFormData.append(imageData, withName: "image", fileName: "\(name).png", mimeType: "image/png")
            }, to: "\(baseURL)/collections", method: .post)
            .uploadProgress { progress in
                let progressPercentage = progress.fractionCompleted * 100
                print(String(format: "Group Upload Progress: %.2f%%", progressPercentage))
            }
            .response { response in
                if let error = response.error {
                    print("Group upload error: \(error.localizedDescription)")
                    continuation.resume(throwing: error)
                } else if let statusCode = response.response?.statusCode, (200...299).contains(statusCode) {
                    print("Group uploaded successfully.")
                    continuation.resume()
                } else {
                    let error = NSError(domain: "GroupUploadError", code: response.response?.statusCode ?? 500, userInfo: nil)
                    continuation.resume(throwing: error)
                }
            }
        }
    }
    
    func completeRecordingSession(id: UUID) async throws -> SpeakingAssessmentResultsDTO {
        let response = await AF.request("\(baseURL)/sessions/\(id.uuidString)/complete", method: .post).serializingData().response
        
        let assesmentResultsResponse = try await decodeResponse(response, successType: AssesmentResultsResponse.self)
        return assesmentResultsResponse.data
    }
    
    func loadArticlesPreview(limit: Int, offset: Int) async throws -> [ArticlePreviewDTO] {
        let response = await AF.request("\(baseURL)/articles?limit=\(limit)&offset=\(offset)").serializingData().response
        
        let articlesResponse = try await decodeResponse(response, successType: ArticlesPreviewResponse.self)
        return articlesResponse.data.articles
    }
    
    func getArticle(id: Int) async throws -> ArticleDTO {
        let response = await AF.request("\(baseURL)/articles/\(id)").serializingData().response
        
        let articleResponse = try await decodeResponse(response, successType: ArticleResponse.self)
        return articleResponse.data.article
    }
    
    func getGroups() async throws -> [WordGroup] {
        let response = await AF.request("\(baseURL)/collections").serializingData().response

        struct CollectionsResponse: Decodable {
            let data: CollectionsData
            struct CollectionsData: Decodable {
                let collections: [WordGroup]
            }
        }
        let collectionsResponse = try await decodeResponse(response, successType: CollectionsResponse.self)
        return collectionsResponse.data.collections
    }
    
    func fetchCollectionDetail(id: UUID) async throws -> FlashcardsCollectionDetailDTO.CollectionData {
        let url = "\(baseURL)/collections/\(id.uuidString)"
        let response = await AF.request(url).serializingData().response
        let collectionResponse = try await decodeResponse(response, successType: FlashcardsCollectionDetailDTO.self)
        return collectionResponse.data.collection
    }
    
    func deleteGroup(id: UUID) async throws {
        let url = "\(baseURL)/collections/\(id.uuidString)"
        let response = await AF.request(url, method: .delete).serializingData().response

        guard let statusCode = response.response?.statusCode else {
            throw NetworkError.badServerResponse
        }
        if (200...299).contains(statusCode) {
            // success, do nothing
            return
        } else if let data = response.data {
            let errorResponse = try? JSONDecoder().decode(ErrorResponse.self, from: data)
            throw errorResponse?.error ?? NetworkError.badServerResponse
        } else {
            throw NetworkError.badServerResponse
        }
    }
    
    func uploadWord(_ word: FlashCardWord, toGroup groupID: UUID) async throws {
        guard let url = URL(string: "\(baseURL)/collections/\(groupID.uuidString)/words") else { return }
        let data = try JSONEncoder().encode(word)
        var request = URLRequest(url: url)
        request.method = .post
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = data
        let response = await AF.request(request).serializingData().response
        if let statusCode = response.response?.statusCode, (200...299).contains(statusCode) {
            return // Success
        } else if let error = response.error {
            throw error
        } else {
            throw NetworkError.badServerResponse
        }
    }
    
    func fetchReviewCollection(groupID: UUID) async throws -> ReviewCollectionResponse.DataResponse.Collection {
        let url = "\(baseURL)/collections/\(groupID.uuidString)/review"
        let response = await AF.request(url).serializingData().response
        let model = try await decodeResponse(response, successType: ReviewCollectionResponse.self)
        return model.data.collection
    }
    
    private func decodeResponse<T: Decodable>(
        _ response: DataResponse<Data, AFError>,
        successType: T.Type
    ) async throws -> T {
        
        guard let statusCode = response.response?.statusCode else {
            throw NetworkError.badServerResponse
        }
        
        switch response.result {
        case .success(let data):
            guard statusCode == 200 else {
                let errorResponse = try JSONDecoder().decode(ErrorResponse.self, from: data)
                throw errorResponse.error
            }
            
            return try JSONDecoder().decode(successType, from: data)
        case .failure(let error):
            throw error
        }
    }
    
}
