//
//  ListeningPracticeView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct ListeningPracticeView: View {
    @EnvironmentObject var learnCoordinator: LearnCoordinator
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    @StateObject private var viewModel = ListeningPracticeViewModel()
    @StateObject private var audioPlayer = AudioPlayerManager.shared

    var body: some View {
        ZStack {
            Rectangle()
                .fill(colorPaletteManager.palette.background)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: ListeningPracticeUI.Spacing.section) {
                    progressSection
                    playerCardSection
                    
                    if let transcriptionError = viewModel.transcriptionError {
                        TranscriptionErrorBanner(text: transcriptionError)
                            .padding(.horizontal)
                    }

                    if !viewModel.upcomingAudio.isEmpty {
                        UpNextSectionView(
                            upcomingAudio: viewModel.upcomingAudio,
                            currentAudioID: viewModel.currentAudio?.id,
                            onSelectAudio: { audio in
                                if !audio.isLocked {
                                    viewModel.selectAudio(audio)
                                }
                            }
                        )
                    }
                }
                .padding(.top)
                .padding(.bottom, ListeningPracticeUI.Spacing.listBottomPadding)
            }
            .scrollIndicators(.hidden)
        }
        .navigationTitle(ListeningPracticeUI.Text.screenTitle)
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            audioPlayer.pause()
            viewModel.stopTranscription()
        }
    }

    private var progressSection: some View {
        VStack(spacing: ListeningPracticeUI.Spacing.small) {
            HStack {
                Text(ListeningPracticeUI.Text.progress)
                    .listeningSecondaryText(font: .subheadline)

                Spacer()

                Text("\(viewModel.getCompletedCount())/\(viewModel.getTotalCount())")
                    .listeningSecondaryText(font: .subheadline)
            }
            
            ListeningProgressBar(
                progress: Double(viewModel.getCompletedCount()) / Double(max(viewModel.getTotalCount(), 1)),
                tint: colorPaletteManager.palette.primary
            )
        }
        .padding(.horizontal)
    }
    
    private var playerCardSection: some View {
        AudioPlayerCard(
            audioPlayer: audioPlayer,
            currentSubtitle: viewModel.currentSubtitle,
            isTranscribingSubtitles: viewModel.isTranscribingSubtitles,
            onPlayPause: {
                viewModel.togglePlayPause()
            },
            onSeekBackward: {
                viewModel.seekBackward()
            },
            onSeekForward: {
                viewModel.seekForward()
            },
            formatTime: { time in
                viewModel.formatTime(time)
            }
        )
        .padding(.horizontal)
    }
}

#Preview {
    NavigationStack {
        ListeningPracticeView()
            .environmentObject(LearnCoordinator())
    }
}
