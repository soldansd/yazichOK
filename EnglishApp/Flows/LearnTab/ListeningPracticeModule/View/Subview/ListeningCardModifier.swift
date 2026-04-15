//
//  ListeningCardModifier.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct ListeningCardModifier: ViewModifier {
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    
    func body(content: Content) -> some View {
        content
            .padding()
            .background(colorPaletteManager.palette.foreground)
            .clipShape(RoundedRectangle(cornerRadius: ListeningPracticeUI.Radius.card))
            .shadow(color: .black.opacity(ListeningPracticeUI.Opacity.cardShadow), radius: 8, x: 0, y: 2)
    }
}
