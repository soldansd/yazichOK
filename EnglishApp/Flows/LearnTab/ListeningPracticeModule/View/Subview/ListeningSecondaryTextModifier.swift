//
//  ListeningSecondaryTextModifier.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct ListeningSecondaryTextModifier: ViewModifier {
    let font: Font
    
    func body(content: Content) -> some View {
        content
            .font(font)
            .foregroundStyle(.secondary)
    }
}
