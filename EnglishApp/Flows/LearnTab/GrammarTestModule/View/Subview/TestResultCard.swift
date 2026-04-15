//
//  TestResultCard.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct TestResultCard: View {
    let isCorrect: Bool
    let explanation: String
    let onContinue: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: GrammarTestUI.Spacing.medium) {
            HStack(spacing: GrammarTestUI.Spacing.medium) {
                Image(systemName: isCorrect ? GrammarTestUI.Symbol.success : GrammarTestUI.Symbol.error)
                    .font(.title2)
                    .foregroundStyle(isCorrect ? .green : .red)

                Text(isCorrect ? GrammarTestUI.Text.correct : GrammarTestUI.Text.incorrect)
                    .font(.headline)
                    .foregroundStyle(isCorrect ? .green : .red)

                Spacer()
            }

            Text(explanation)
                .font(.body)
                .foregroundStyle(isCorrect ? Color(red: 0.0, green: 0.5, blue: 0.4) : .red.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)

            Button {
                onContinue()
            } label: {
                Text(GrammarTestUI.Text.continueAction)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isCorrect ? Color(red: 0.0, green: 0.6, blue: 0.5) : .red)
                    .clipShape(RoundedRectangle(cornerRadius: GrammarTestUI.Radius.control))
            }
        }
        .padding()
        .background(isCorrect ? Color(red: 0.85, green: 0.98, blue: 0.95) : .red.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: GrammarTestUI.Radius.card))
        .shadow(color: .black.opacity(GrammarTestUI.Opacity.resultShadow), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    VStack(spacing: 20) {
        TestResultCard(
            isCorrect: true,
            explanation: "The third person singular (he/she/it) in Present Simple takes -s or -es at the end of the verb.",
            onContinue: {}
        )

        TestResultCard(
            isCorrect: false,
            explanation: "Remember: third person singular requires the -s ending in Present Simple.",
            onContinue: {}
        )
    }
    .padding()
}
