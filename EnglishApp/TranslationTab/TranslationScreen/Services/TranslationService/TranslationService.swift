//
//  TranslationService.swift
//  EnglishApp
//
//  Created by Daniil on 13/04/2026.
//

import Translation

@Observable
final class TranslationService {
    
    var sourceText: String = ""
    var targetText: String?
    
    var translationConfiguration: TranslationSession.Configuration?
    
    var sourceLanguage: Locale.Language = .init(languageCode: .russian)
    var targetLanguage: Locale.Language = .init(languageCode: .english)
    
    func triggerTranslation() {
        if translationConfiguration == nil {
            createTranslationConfiguration()
            return
        }
        
        if translationConfiguration?.source != sourceLanguage || translationConfiguration?.target != targetLanguage {
            createTranslationConfiguration()
            return
        }
        
        translationConfiguration?.invalidate()
    }
    
    func swapLanguages() {
        swap(&sourceLanguage, &targetLanguage)
    }
    
    private func createTranslationConfiguration() {
        translationConfiguration = .init(source: sourceLanguage, target: targetLanguage)
    }
}
