//
//  MemoriseWordsView.swift
//  EnglishApp
//
//  Created by Claude on 15/11/2025.
//

import SwiftUI
import AVFoundation

struct MemoriseWordsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var coordinator: HomeCoordinator
    @StateObject private var viewModel: MemoriseViewModel
    @State private var cardRotation: Double = 0
    @State private var showBack: Bool = false
    @State private var showText: Bool = true
    @State private var correctCount: Int = 0
    @State private var wrongCount: Int = 0

    init(groupID: UUID) {
        _viewModel = StateObject(wrappedValue: MemoriseViewModel(groupID: groupID))
    }

    var body: some View {
        ZStack {
            Rectangle().fill(.appBackground).ignoresSafeArea()

            if viewModel.isLoading {
                ProgressView("Loading review words...")
            } else if viewModel.showingStatistics {
                statisticsView
            } else {
                reviewContent
            }
        }
        .navigationBarBackButtonHidden()
        .navigationTitle("Words Review")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                BackButtonToolbar()
            }
        }
        .task {
            await viewModel.fetchWords()
        }
    }

    private var reviewContent: some View {
        VStack(spacing: 0) {
            // Progress/statistics bar
            if viewModel.words.count > 0 {
                VStack(spacing: 8) {
                    HStack {
                        Text("\(viewModel.remainingCards) words left")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Spacer()
                        HStack(spacing: 16) {
                            Label("\(correctCount)", systemImage: "checkmark.circle.fill").foregroundColor(.darkGreen).font(.caption)
                            Label("\(wrongCount)", systemImage: "xmark.circle.fill").foregroundColor(.darkRed).font(.caption)
                        }
                    }
                    .padding(.horizontal)
                    GeometryReader { geometry in
                        ZStack(alignment: .leading) {
                            Rectangle()
                                .fill(.gray.opacity(0.2))
                                .frame(height: 4)
                            Rectangle()
                                .fill(.darkBlue)
                                .frame(width: geometry.size.width * CGFloat(Double(viewModel.currentIndex)/Double(max(viewModel.words.count - 1,1))), height: 4)
                        }
                    }
                    .frame(height: 4)
                    .padding(.horizontal)
                }
                .padding(.vertical, 12)
            }
            Spacer()
            if let currentCard = viewModel.currentCard {
                flashCardView(for: currentCard)
                    .padding(.horizontal, 24)
                    .onTapGesture {
                        showText = false
                        withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                            showBack.toggle()
                            cardRotation = cardRotation == 0 ? 180 : 0
                        }
                        Task {
                            try await Task.sleep(nanoseconds: 250_000_000)
                            showText = true
                        }
                    }
            }
            Spacer()
            // Action buttons
            HStack(spacing: 16) {
                Button {
                    withAnimation {
                        viewModel.markAsUnknown()
                        cardRotation = 0
                        showBack = false
                        wrongCount += 1
                    }
                } label: {
                    HStack { Image(systemName: "xmark"); Text("Don't know") }
                        .foregroundStyle(.darkRed)
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.pastelRed.opacity(0.5))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                Button {
                    withAnimation {
                        viewModel.markAsKnown()
                        cardRotation = 0
                        showBack = false
                        correctCount += 1
                    }
                } label: {
                    HStack { Image(systemName: "checkmark"); Text("Know") }
                        .foregroundStyle(.darkGreen)
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.pastelGreen.opacity(0.5))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 16)
            // Timer bar
            HStack(spacing: 32) {
                HStack(spacing: 8) {
                    Image(systemName: "clock.fill").foregroundStyle(.darkBlue)
                    Text("Time: \(viewModel.formattedTime)").font(.caption)
                }
            }
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(radius: 2)
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
    }

    private func flashCardView(for card: ReviewWord) -> some View {
        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: 20).fill(.white).shadow(radius: 8)
                .rotation3DEffect(
                    .degrees(cardRotation),
                    axis: (x: 0, y: 1, z: 0)
                )
            if showText {
                VStack(spacing: 20) {
                    HStack(alignment: .center) {
                        Text(cardRotation == 0 ? "English" : "Transaltion").font(.caption).foregroundStyle(.secondary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                        Spacer()
                        if !showBack {
                            Button(action: {
                                speak(word: card.word)
                            }) {
                                Image(systemName: "speaker.wave.2.fill")
                                    .foregroundColor(.darkBlue)
                                    .frame(width: 12, height: 12)
                                    .padding(16)
                                    .background(Color.white.opacity(0.7))
                                    .clipShape(Circle())
                                    .shadow(radius: 2)
                            }
                        }
                    }
                   
                    Spacer()
                    VStack(spacing: 12) {
                        Text(cardRotation == 0 ? card.word : card.translation)
                            .font(.system(size: 42, weight: .bold))
                            .multilineTextAlignment(.center)
                    }
                    Spacer()
                    if cardRotation == 0 {
                        Text(card.example)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    Spacer()
                }
                .padding(.vertical, 32)
                .padding(.horizontal, 24)
            }
        }
        .frame(height: 400)
    }

    private let synthesizer = AVSpeechSynthesizer()
    
    @MainActor
    func speak(word text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-GB")
        utterance.rate = 0.4  // 0.1 is extremely slow. Normal range is 0.4–0.5
        synthesizer.speak(utterance)
    }

    private var statisticsView: some View {
        VStack(spacing: 24) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundStyle(.darkGreen)
            Text("Session Complete!")
                .font(.title).bold()
            HStack(spacing: 40) {
                Label("\(correctCount)", systemImage: "checkmark.circle.fill").foregroundColor(.darkGreen).font(.title2)
                Label("\(wrongCount)", systemImage: "xmark.circle.fill").foregroundColor(.darkRed).font(.title2)
                Label("\(viewModel.words.count)", systemImage: "doc.on.doc").foregroundColor(.darkBlue).font(.title2)
            }
            VStack(spacing: 16) {
                Text("Time: \(viewModel.formattedTime)")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            VStack(spacing: 12) {
                Button {
                    correctCount = 0; wrongCount = 0; viewModel.restartSession()
                } label: {
                    Text("Review Again")
                        .foregroundStyle(.white)
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.darkBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                Button {
                    coordinator.popToRoot()
                } label: {
                    Text("Back to Home")
                        .foregroundStyle(.darkBlue)
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.pastelBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding(.horizontal)
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        MemoriseWordsView(groupID: UUID())
            .environmentObject(HomeCoordinator())
    }
}
