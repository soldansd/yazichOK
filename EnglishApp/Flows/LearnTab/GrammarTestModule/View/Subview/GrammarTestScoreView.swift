//
//  GrammarTestScoreView.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct GrammarTestScoreView: View {
    let correctAnswers: Int
    let totalQuestions: Int
    
    var body: some View {
        HStack(spacing: GrammarTestUI.Spacing.small) {
            Text("\(correctAnswers)/\(totalQuestions)")
                .font(.headline)
                .foregroundStyle(.green)
            
            Image(systemName: GrammarTestUI.Symbol.trophy)
                .foregroundStyle(.green)
        }
    }
}
