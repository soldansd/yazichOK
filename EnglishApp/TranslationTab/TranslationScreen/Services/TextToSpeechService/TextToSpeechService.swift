//
//  TextToSpeechService.swift
//  EnglishApp
//
//  Created by Daniil on 10/04/2026.
//

import Foundation
import AVFoundation

final class TextToSpeechService {
    
    private let synthesizer = AVSpeechSynthesizer()
    
    func speak(_ text: String) {
        guard !synthesizer.isSpeaking else { return }
        
        AVSpeechSynthesizer.requestPersonalVoiceAuthorization { status in
            if status == .authorized {
                let personalVoices = AVSpeechSynthesisVoice.speechVoices().filter { $0.voiceTraits.contains(.isPersonalVoice) }
                
                let utterance = AVSpeechUtterance(string: text)
                utterance.rate = 0.53
                utterance.pitchMultiplier = 1.0
                utterance.volume = 0.8
                
                let voice =
                    if let personalVoice = personalVoices.first {
                        personalVoice
                    } else {
                        AVSpeechSynthesisVoice(language: "en-GB")
                    }
                
                utterance.voice = voice
                
                self.synthesizer.speak(utterance)
            }
        }
    }
}
