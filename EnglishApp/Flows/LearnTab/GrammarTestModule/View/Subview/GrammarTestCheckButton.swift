//
//  GrammarTestCheckButton.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct GrammarTestCheckButton: View {
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    let enabled: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text(GrammarTestUI.Text.check)
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    enabled
                        ? colorPaletteManager.palette.primary
                        : colorPaletteManager.palette.secondary
                )
                .clipShape(RoundedRectangle(cornerRadius: GrammarTestUI.Radius.control))
        }
        .disabled(!enabled)
    }
}
