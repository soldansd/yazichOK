//
//  TranslationCardModifier.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct TranslationCardModifier: ViewModifier {
    let background: Color
    
    func body(content: Content) -> some View {
        content
            .padding()
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: TranslationUI.Radius.card))
    }
}
