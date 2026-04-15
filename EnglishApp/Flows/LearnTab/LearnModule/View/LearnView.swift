//
//  LearnView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct LearnView: View {
    @StateObject private var learnCoordinator = LearnCoordinator()
    @StateObject private var authManager = MockAuthManager.shared
    @Environment(ColorPaletteManager.self) private var colorPaletteManager

    var body: some View {
        NavigationStack(path: $learnCoordinator.path) {
            ZStack {
                Rectangle()
                    .fill(colorPaletteManager.palette.background)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    HStack {
                        Image(systemName: LearnUI.Symbol.avatar)
                            .resizable()
                            .scaledToFit()
                            .frame(width: LearnUI.Size.avatar, height: LearnUI.Size.avatar)
                            .foregroundStyle(colorPaletteManager.palette.primary)

                        VStack(alignment: .leading, spacing: LearnUI.Spacing.profileText) {
                            if let user = authManager.currentUser {
                                Text("Hello, \(user.fullName.components(separatedBy: " ").first ?? user.fullName)!")
                                    .font(.body)
                                    .bold()
                            } else {
                                Text(LearnUI.Text.hello)
                                    .font(.body)
                                    .bold()
                            }

                            Text(LearnUI.Text.level)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Button {
                            
                        } label: {
                            Image(systemName: LearnUI.Symbol.bell)
                                .foregroundStyle(colorPaletteManager.palette.primary)
                        }
                    }
                    .padding()

                    VStack(spacing: 0) {
                        LearnOptionRow(
                            title: LearnUI.Text.listeningPractice,
                            action: {
                                learnCoordinator.push(.listeningPractice)
                            }
                        )

                        Divider()
                            .padding(.leading, LearnUI.Spacing.dividerInset)

                        LearnOptionRow(
                            title: LearnUI.Text.tests,
                            action: {
                                learnCoordinator.push(.grammarTopics)
                            }
                        )

                        Divider()
                            .padding(.leading, LearnUI.Spacing.dividerInset)
                    }
                    .background(colorPaletteManager.palette.foreground)
                    .clipShape(RoundedRectangle(cornerRadius: 0))

                    Spacer()
                }
            }
            .navigationBarHidden(true)
            .navigationDestination(for: LearnScreen.self) { screen in
                switch screen {
                case .grammarTopics:
                    GrammarTopicsView()
                        .environmentObject(learnCoordinator)

                case .grammarTest(let topicID):
                    if let topic = GrammarTopic.mockTopics.first(where: { $0.id == topicID }) {
                        GrammarTestView(topicID: topicID, topicName: topic.name)
                            .environmentObject(learnCoordinator)
                    }

                case .listeningPractice:
                    ListeningPracticeView()
                        .environmentObject(learnCoordinator)
                }
            }
        }
    }
}

#Preview {
    LearnView()
}
