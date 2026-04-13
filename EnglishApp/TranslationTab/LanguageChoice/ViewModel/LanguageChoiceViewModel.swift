//
//  LanguageChoiceViewModel.swift
//  EnglishApp
//
//  Created by Daniil on 27/03/2026.
//

import Foundation
import Translation

@Observable
final class LanguageChoiceViewModel {
    
    var availableLanguages: [Locale.Language] = []
    
    func fetchAvailableLanguages() async {
        let languageAvailability = LanguageAvailability()
        availableLanguages = await languageAvailability.supportedLanguages
    }
}
