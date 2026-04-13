//
//  TranslatorViewModel.swift
//  EnglishApp
//
//  Created by Daniil on 27/03/2026.
//

import Foundation
import Translation

@Observable
final class TranslatorViewModel {
    
    init(
        translationService: TranslationService = TranslationService(),
        textToSpeechService: TextToSpeechService = TextToSpeechService(),
        speechRecognizer: SpeechRecognizer = SpeechRecognizer(locale: Locale(languageCode: .english))
    ) {
        self.translationService = translationService
        self.textToSpeechService = textToSpeechService
        self.speechRecognizer = speechRecognizer
    }
    
    // MARK: - Translation
    
    let translationService: TranslationService
   
    var sourceText: String {
        get { translationService.sourceText }
        set { translationService.sourceText = newValue }
    }
    
    var targetText: String? {
        get { translationService.targetText }
        set { translationService.targetText = newValue }
    }
    
    var sourceLanguage: Locale.Language {
        get { translationService.sourceLanguage }
        set { translationService.sourceLanguage = newValue }
    }
    
    var targetLanguage: Locale.Language {
        get { translationService.targetLanguage }
        set { translationService.targetLanguage = newValue }
    }
    
    var translationConfiguration: TranslationSession.Configuration? {
        translationService.translationConfiguration
    }
    
    func triggerTranslation() {
        translationService.triggerTranslation()
    }
    
    func swapLanguages() {
        translationService.swapLanguages()
    }
    
    // MARK: - Text to speech
    
    let textToSpeechService: TextToSpeechService
    
    func voiceOverTargetText() {
        guard let targetText = translationService.targetText else { return }
        textToSpeechService.speak(targetText)
    }
    
    // MARK: - Transcription
    
    var speechRecognizer: SpeechRecognizer
    var isTranscribing: Bool = false
    
    @MainActor func startTranscribing() {
        let locale = Locale(languageCode: translationService.sourceLanguage.languageCode)
        speechRecognizer = SpeechRecognizer(locale: locale)
        speechRecognizer.startTranscribing()
        isTranscribing = true
    }
    
    @MainActor func stopTranscribing() {
        speechRecognizer.stopTranscribing()
        isTranscribing = false
        translationService.sourceText = speechRecognizer.transcript
    }
}
