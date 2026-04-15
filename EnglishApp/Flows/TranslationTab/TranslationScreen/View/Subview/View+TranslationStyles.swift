//
//  View+TranslationStyles.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

extension View {
    func translationCardStyle(background: Color) -> some View {
        modifier(TranslationCardModifier(background: background))
    }
}
