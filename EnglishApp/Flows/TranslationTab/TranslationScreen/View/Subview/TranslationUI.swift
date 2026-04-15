//
//  TranslationUI.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

enum TranslationUI {
    enum Spacing {
        static let xSmall: CGFloat = 4
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let section: CGFloat = 20
    }
    
    enum Radius {
        static let divider: CGFloat = 2
        static let card: CGFloat = 20
        static let cta: CGFloat = 16
    }
    
    enum Size {
        static let icon: CGFloat = 20
        static let swapIcon: CGFloat = 32
        static let dividerWidth: CGFloat = 100
        static let dividerHeight: CGFloat = 4
    }
    
    enum Layout {
        static let horizontalPadding: CGFloat = 16
        static let inputVerticalPadding: CGFloat = 14
        static let sourceBottomPadding: CGFloat = 32
        static let translatedTopPadding: CGFloat = 32
    }
    
    enum Text {
        static let enterText = "Enter text"
        static let translating = "Translating..."
        static let translate = "Translate"
        static let camera = "Camera"
        static let chat = "Chat"
    }
    
    enum Symbol {
        static let menu = "ellipsis.circle"
        static let camera = "camera"
        static let chat = "chart.bar.horizontal.page"
        static let microphone = "microphone.fill"
        static let stop = "stop.circle"
        static let clear = "xmark.circle.fill"
        static let speaker = "speaker.wave.2.fill"
        static let swap = "repeat"
    }
}
