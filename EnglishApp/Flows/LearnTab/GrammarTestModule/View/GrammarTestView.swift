//
//  GrammarTestView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct GrammarTestView: View {
    @EnvironmentObject var learnCoordinator: LearnCoordinator
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    @StateObject private var viewModel: GrammarTestViewModel
    @State private var showingSummary = false

    init(topicID: String, topicName: String) {
        _viewModel = StateObject(wrappedValue: GrammarTestViewModel(topicID: topicID, topicName: topicName))
    }

    var body: some View {
        ZStack {
            Rectangle()
                .fill(colorPaletteManager.palette.background)
                .ignoresSafeArea()

            if showingSummary {
                summaryView
            } else {
                VStack(spacing: 0) {
                    GrammarTestProgressBar(progress: viewModel.getProgressPercentage())

                    ScrollView {
                        VStack(spacing: GrammarTestUI.Spacing.section) {
                            if let currentQuestion = viewModel.currentQuestion {
                                TestQuestionCard(
                                    question: currentQuestion,
                                    questionNumber: viewModel.session.currentQuestionIndex + 1,
                                    totalQuestions: viewModel.session.totalQuestions,
                                    selectedAnswerIndex: viewModel.selectedAnswerIndex,
                                    hasCheckedAnswer: viewModel.hasCheckedAnswer,
                                    isAnswerCorrect: viewModel.isAnswerCorrect,
                                    onSelectAnswer: { index in
                                        viewModel.selectAnswer(index)
                                    }
                                )

                                if !viewModel.hasCheckedAnswer {
                                    GrammarTestCheckButton(
                                        enabled: viewModel.canCheckAnswer,
                                        onTap: {
                                            viewModel.checkAnswer()
                                        }
                                    )
                                    .padding(.horizontal)
                                }

                                if viewModel.showingResult {
                                    TestResultCard(
                                        isCorrect: viewModel.isAnswerCorrect,
                                        explanation: currentQuestion.explanation,
                                        onContinue: {
                                            viewModel.continueToNextQuestion()

                                            if viewModel.session.isCompleted {
                                                showingSummary = true
                                            }
                                        }
                                    )
                                    .padding(.horizontal)
                                    .transition(.move(edge: .bottom).combined(with: .opacity))
                                }
                            }
                        }
                        .padding(.top)
                        .padding(.bottom, GrammarTestUI.Spacing.bottomInset)
                    }
                }
            }
        }
        .navigationTitle(viewModel.session.topicName)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                GrammarTestScoreView(
                    correctAnswers: viewModel.session.correctAnswersCount,
                    totalQuestions: viewModel.session.totalQuestions
                )
            }
        }
    }
    
    private var summaryView: some View {
        TestSummaryView(
            topicName: viewModel.session.topicName,
            correctAnswers: viewModel.session.correctAnswersCount,
            incorrectAnswers: viewModel.session.incorrectAnswersCount,
            totalQuestions: viewModel.session.totalQuestions,
            onClose: {
                learnCoordinator.pop()
            }
        )
    }
}

#Preview {
    NavigationStack {
        GrammarTestView(topicID: "present-simple", topicName: "Present Simple")
            .environmentObject(LearnCoordinator())
    }
}
