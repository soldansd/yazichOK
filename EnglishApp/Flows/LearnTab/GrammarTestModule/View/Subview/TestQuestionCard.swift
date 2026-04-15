//
//  TestQuestionCard.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct TestQuestionCard: View {
    let question: TestQuestion
    let questionNumber: Int
    let totalQuestions: Int
    let selectedAnswerIndex: Int?
    let hasCheckedAnswer: Bool
    let isAnswerCorrect: Bool
    let onSelectAnswer: (Int) -> Void
    @Environment(ColorPaletteManager.self) private var colorPaletteManager

    var body: some View {
        VStack(alignment: .leading, spacing: GrammarTestUI.Spacing.section) {
            Text("\(GrammarTestUI.Text.question) \(questionNumber) \(GrammarTestUI.Text.of) \(totalQuestions)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(question.question)
                .font(.body)
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)

            VStack(spacing: GrammarTestUI.Spacing.medium) {
                ForEach(Array(question.options.enumerated()), id: \.offset) { index, option in
                    answerButton(text: option, index: index)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @ViewBuilder
    private func answerButton(text: String, index: Int) -> some View {
        Button {
            onSelectAnswer(index)
        } label: {
            HStack {
                Text(text)
                    .font(.body)
                    .foregroundStyle(textColor(for: index))
                    .multilineTextAlignment(.leading)

                Spacer()

                if hasCheckedAnswer && index == selectedAnswerIndex {
                    Image(systemName: isAnswerCorrect ? GrammarTestUI.Symbol.checkmark : GrammarTestUI.Symbol.xmark)
                        .foregroundStyle(isAnswerCorrect ? .green : .red)
                }
            }
            .padding()
            .background(backgroundColor(for: index))
            .overlay(
                RoundedRectangle(cornerRadius: GrammarTestUI.Radius.control)
                    .stroke(borderColor(for: index), lineWidth: isSelected(index) ? 2 : 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: GrammarTestUI.Radius.control))
        }
        .buttonStyle(.plain)
        .disabled(hasCheckedAnswer)
    }

    private func isSelected(_ index: Int) -> Bool {
        selectedAnswerIndex == index
    }

    private func backgroundColor(for index: Int) -> Color {
        if hasCheckedAnswer && isSelected(index) {
            return isAnswerCorrect ? .green.opacity(0.1) : .red.opacity(0.1)
        }
        
        return isSelected(index)
            ? colorPaletteManager.palette.secondary.opacity(0.25)
            : colorPaletteManager.palette.foreground
    }

    private func borderColor(for index: Int) -> Color {
        if hasCheckedAnswer && isSelected(index) {
            return isAnswerCorrect ? .green : .red
        }
        return isSelected(index) ? colorPaletteManager.palette.primary : .gray.opacity(0.3)
    }

    private func textColor(for index: Int) -> Color {
        if hasCheckedAnswer && !isSelected(index) {
            return .gray
        }
        return .primary
    }
}

#Preview {
    TestQuestionCard(
        question: TestQuestion.mockQuestions(for: "present-simple")[0],
        questionNumber: 12,
        totalQuestions: 20,
        selectedAnswerIndex: 0,
        hasCheckedAnswer: false,
        isAnswerCorrect: true,
        onSelectAnswer: { _ in }
    )
    .padding()
}
