//
//  LanguageChoiceView.swift
//  EnglishApp
//
//  Created by Daniil on 27/03/2026.
//

import SwiftUI

struct LanguageChoiceView: View {
    
    @Binding var selectedLanguage: Locale.Language
    @State private var vm = LanguageChoiceViewModel()
    @Environment(\.dismiss) var dismiss
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    
    var body: some View {
        List(vm.availableLanguages, id: \.self) { language in
            let isSelected = language.minimalIdentifier == selectedLanguage.minimalIdentifier
            
            Text(language.localizedLanguageName() ?? "")
                .lineLimit(1)
                .font(.title2)
                .foregroundStyle(isSelected ? colorPaletteManager.palette.primary : .primary)
                .listRowBackground(colorPaletteManager.palette.foreground)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, TranslationUI.Spacing.small)
                .contentShape(Rectangle())
                .onTapGesture {
                    selectedLanguage = language
                    dismiss()
                }
                .overlay(alignment: .trailing) {
                    if isSelected {
                        Image(systemName: "checkmark")
                            .imageScale(.large)
                            .foregroundStyle(colorPaletteManager.palette.primary)
                    }
                }
        }
        .scrollContentBackground(.hidden)
        .background(colorPaletteManager.palette.background)
        .scrollIndicators(.hidden)
        .task {
            await vm.fetchAvailableLanguages()
        }
    }
}

#Preview {
    LanguageChoiceView(selectedLanguage: .constant(Locale.Language(languageCode: .english)))
}
