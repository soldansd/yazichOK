//
//  TestSummaryView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct TestSummaryView: View {
    let topicName: String
    let correctAnswers: Int
    let incorrectAnswers: Int
    let totalQuestions: Int
    let onClose: () -> Void
    @Environment(ColorPaletteManager.self) private var colorPaletteManager

    private var scorePercentage: Int {
        guard totalQuestions > 0 else { return 0 }
        return Int((Double(correctAnswers) / Double(totalQuestions)) * 100)
    }

    private var resultMessage: String {
        switch scorePercentage {
        case 90...100:
            return GrammarTestUI.Text.excellent
        case 70..<90:
            return GrammarTestUI.Text.great
        case 50..<70:
            return GrammarTestUI.Text.good
        default:
            return GrammarTestUI.Text.keepPracticing
        }
    }

    var body: some View {
        VStack(spacing: GrammarTestUI.Spacing.large) {
            Spacer()

            Image(systemName: scorePercentage >= 70 ? GrammarTestUI.Symbol.trophy : GrammarTestUI.Symbol.success)
                .font(.system(size: GrammarTestUI.Size.summaryIcon))
                .foregroundStyle(scorePercentage >= 70 ? .yellow : .green)
                .padding()

            Text(resultMessage)
                .font(.title)
                .bold()

            Text(topicName)
                .font(.headline)
                .foregroundStyle(.secondary)

            VStack(spacing: GrammarTestUI.Spacing.medium) {
                Text("\(scorePercentage)%")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundStyle(colorPaletteManager.palette.primary)

                Divider()

                HStack {
                    Image(systemName: GrammarTestUI.Symbol.success)
                        .foregroundStyle(.green)
                    Text(GrammarTestUI.Text.correctAnswers)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text("\(correctAnswers)")
                        .bold()
                        .foregroundStyle(.green)
                }

                HStack {
                    Image(systemName: GrammarTestUI.Symbol.error)
                        .foregroundStyle(.red)
                    Text(GrammarTestUI.Text.incorrectAnswers)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text("\(incorrectAnswers)")
                        .bold()
                        .foregroundStyle(.red)
                }

                Divider()

                HStack {
                    Text(GrammarTestUI.Text.totalQuestions)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text("\(totalQuestions)")
                        .bold()
                }
            }
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: GrammarTestUI.Radius.card))
            .shadow(color: .black.opacity(GrammarTestUI.Opacity.shadow), radius: 8, x: 0, y: 4)
            .padding(.horizontal)

            Spacer()

            Button {
                onClose()
            } label: {
                Text(GrammarTestUI.Text.done)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(colorPaletteManager.palette.primary)
                    .clipShape(RoundedRectangle(cornerRadius: GrammarTestUI.Radius.control))
            }
            .padding(.horizontal)
            .padding(.bottom, GrammarTestUI.Spacing.bottomInset)
        }
    }
}

#Preview {
    ZStack {
        Rectangle()
            .fill(.blue)
            .ignoresSafeArea()

        TestSummaryView(
            topicName: "Present Simple",
            correctAnswers: 16,
            incorrectAnswers: 4,
            totalQuestions: 20,
            onClose: {}
        )
    }
}
