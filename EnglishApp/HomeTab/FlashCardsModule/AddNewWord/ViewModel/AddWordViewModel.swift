//
//  AddWordViewModel.swift
//  EnglishApp
//
//  Created by Claude on 15/11/2025.
//

import Foundation
import SwiftUI

class AddWordViewModel: ObservableObject {
    @Published var word = ""
    @Published var translation = ""
    @Published var exampleSentence = ""
    
    private let groupID: UUID
    
    init(groupID: UUID) {
        self.groupID = groupID
    }

    var isValid: Bool {
        !word.isEmpty && !translation.isEmpty
    }

    func saveCard() {

    }

    func clearForm() {
        word = ""
        translation = ""
        exampleSentence = ""
    }
}
