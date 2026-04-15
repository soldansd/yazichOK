//
//  AddNewWordsGroupViewModel.swift
//  EnglishApp
//
//  Created by Daniil on 23/11/2025.
//

import Foundation
import ImagePlayground
import UIKit

@MainActor
final class AddNewWordsGroupViewModel: ObservableObject {
    
    @Published var wordsGroup = WordsGroup()
    @Published var isGeneratingImage: Bool = false
    @Published var isUploading: Bool = false
    private let networkManager = NetworkManager.shared
    
    func saveNewGroup() async {
        guard !wordsGroup.name.isEmpty, let imageData = wordsGroup.image else { return }
        isUploading = true
        defer { isUploading = false }
        do {
            try await networkManager.uploadWordsGroup(name: wordsGroup.name, imageData: imageData)
            // Optionally handle success (notify UI, clear form, etc.)
        } catch {
            // Optionally handle error (show alert, etc.)
            print("Failed to upload group: \(error)")
        }
    }
    
    func generateImage() async throws {
        isGeneratingImage = true
        let imageCreator = try await ImageCreator()
        let style = ImagePlaygroundStyle.animation
        let images = imageCreator.images(for: [.text(wordsGroup.name)], style: style, limit: 1)
        for try await image in images {
            wordsGroup.image = UIImage(cgImage: image.cgImage).jpegData(compressionQuality: 0.8)
        }
        isGeneratingImage = false
    }
}
