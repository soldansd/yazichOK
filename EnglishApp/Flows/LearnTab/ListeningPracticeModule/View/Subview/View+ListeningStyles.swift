//
//  View+ListeningStyles.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

extension View {
    func listeningCardStyle() -> some View {
        modifier(ListeningCardModifier())
    }
    
    func listeningSecondaryText(font: Font = .caption) -> some View {
        modifier(ListeningSecondaryTextModifier(font: font))
    }
}
