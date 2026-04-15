//
//  GrammarTestUI.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

enum GrammarTestUI {
    enum Spacing {
        static let xSmall: CGFloat = 4
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let section: CGFloat = 20
        static let bottomInset: CGFloat = 32
    }
    
    enum Size {
        static let progressBarHeight: CGFloat = 6
        static let summaryIcon: CGFloat = 80
    }
    
    enum Radius {
        static let control: CGFloat = 12
        static let card: CGFloat = 16
    }
    
    enum Opacity {
        static let progressTrack: CGFloat = 0.2
        static let shadow: CGFloat = 0.1
        static let resultShadow: CGFloat = 0.05
    }
    
    enum Text {
        static let check = "Check"
        static let done = "Done"
        static let continueAction = "Continue"
        static let question = "Question"
        static let of = "of"
        static let correct = "Correct!"
        static let incorrect = "Incorrect"
        static let correctAnswers = "Correct answers:"
        static let incorrectAnswers = "Incorrect answers:"
        static let totalQuestions = "Total questions:"
        static let excellent = "Excellent work!"
        static let great = "Great job!"
        static let good = "Good effort!"
        static let keepPracticing = "Keep practicing!"
    }
    
    enum Symbol {
        static let trophy = "trophy.fill"
        static let success = "checkmark.circle.fill"
        static let error = "xmark.circle.fill"
        static let checkmark = "checkmark"
        static let xmark = "xmark"
    }
}
