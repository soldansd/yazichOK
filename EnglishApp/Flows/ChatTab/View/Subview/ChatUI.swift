//
//  ChatUI.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

enum ChatUI {
    enum Spacing {
        static let xSmall: CGFloat = 4
        static let small: CGFloat = 10
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
    }
    
    enum Layout {
        static let rowPaddingHorizontal: CGFloat = 16
        static let rowTopPadding: CGFloat = 12
        static let rowBottomPadding: CGFloat = 64
        static let bubbleMinSpacer: CGFloat = 40
        static let bubbleHorizontalPadding: CGFloat = 14
        static let inputBarShadowRadius: CGFloat = 15
        static let sendIconSize: CGFloat = 28
    }
    
    enum Radius {
        static let bubble: CGFloat = 16
    }
    
    enum Text {
        static let inputPlaceholder = "Type a sentence to practice…"
    }
    
    enum Symbol {
        static let send = "arrow.up.circle.fill"
        static let assistantAvatar = "apple.intelligence"
    }
}
