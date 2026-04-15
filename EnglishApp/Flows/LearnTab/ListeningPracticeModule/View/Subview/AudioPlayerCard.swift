//
//  AudioPlayerCard.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct AudioPlayerCard: View {
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    @ObservedObject var audioPlayer: AudioPlayerManager
    let currentSubtitle: String
    let isTranscribingSubtitles: Bool
    let onPlayPause: () -> Void
    let onSeekBackward: () -> Void
    let onSeekForward: () -> Void
    let formatTime: (TimeInterval) -> String

    var body: some View {
        VStack(spacing: ListeningPracticeUI.Spacing.section) {
            headerSection
            artworkSection
            subtitleSection
            progressSection
            timeSection
            playbackControlsSection
        }
        .listeningCardStyle()
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: ListeningPracticeUI.Spacing.xSmall) {
            Text(ListeningPracticeUI.Text.nowPlaying)
                .listeningSecondaryText()
                .frame(maxWidth: .infinity, alignment: .leading)
            
            if let currentAudio = audioPlayer.currentAudio {
                Text(currentAudio.title)
                    .font(.title3)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
    
    private var artworkSection: some View {
        ZStack {
            Circle()
                .fill(.gray.opacity(ListeningPracticeUI.Opacity.artworkBackground))
                .frame(
                    width: ListeningPracticeUI.Size.artworkContainer,
                    height: ListeningPracticeUI.Size.artworkContainer
                )
            
            if audioPlayer.isLoading {
                ProgressView()
                    .scaleEffect(1.5)
            } else {
                Image(systemName: audioPlayer.isPlaying ? ListeningPracticeUI.Symbol.waveformFill : ListeningPracticeUI.Symbol.waveform)
                    .resizable()
                    .scaledToFit()
                    .frame(
                        width: ListeningPracticeUI.Size.artworkIcon,
                        height: ListeningPracticeUI.Size.artworkIcon
                    )
                    .foregroundStyle(colorPaletteManager.palette.primary)
            }
        }
        .padding(.vertical, ListeningPracticeUI.Spacing.small)
    }
    
    private var progressSection: some View {
        ListeningProgressBar(
            progress: audioPlayer.duration > 0 ? audioPlayer.currentTime / audioPlayer.duration : 0,
            tint: colorPaletteManager.palette.primary
        )
    }
    
    private var timeSection: some View {
        HStack {
            Text(formatTime(audioPlayer.currentTime))
                .listeningSecondaryText()
            
            Spacer()
            
            Text(formatTime(audioPlayer.duration))
                .listeningSecondaryText()
        }
    }
    
    private var playbackControlsSection: some View {
        HStack(spacing: ListeningPracticeUI.Size.playbackControlsSpacing) {
            Button {
                onSeekBackward()
            } label: {
                Image(systemName: ListeningPracticeUI.Symbol.backward)
                    .font(.title2)
                    .foregroundStyle(.primary)
            }
            .disabled(audioPlayer.currentAudio == nil)
            
            Button {
                onPlayPause()
            } label: {
                ZStack {
                    Circle()
                        .fill(colorPaletteManager.palette.primary)
                        .frame(
                            width: ListeningPracticeUI.Size.playPauseButton,
                            height: ListeningPracticeUI.Size.playPauseButton
                        )
                    
                    Image(systemName: audioPlayer.isPlaying ? ListeningPracticeUI.Symbol.pause : ListeningPracticeUI.Symbol.play)
                        .font(.title)
                        .foregroundStyle(.white)
                        .offset(x: audioPlayer.isPlaying ? 0 : 2)
                }
            }
            .disabled(audioPlayer.currentAudio == nil)
            
            Button {
                onSeekForward()
            } label: {
                Image(systemName: ListeningPracticeUI.Symbol.forward)
                    .font(.title2)
                    .foregroundStyle(.primary)
            }
            .disabled(audioPlayer.currentAudio == nil)
        }
    }
    
    private var subtitleSection: some View {
        VStack(alignment: .leading, spacing: ListeningPracticeUI.Spacing.small) {
            Text(ListeningPracticeUI.Text.subtitles)
                .listeningSecondaryText()
            
            if isTranscribingSubtitles {
                HStack(spacing: ListeningPracticeUI.Spacing.small) {
                    ProgressView()
                        .controlSize(.small)
                    Text(ListeningPracticeUI.Text.generatingSubtitles)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
            } else {
                Text(currentSubtitle.isEmpty ? " " : currentSubtitle)
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .animation(.easeInOut(duration: 0.2), value: currentSubtitle)
            }
        }
        .padding(ListeningPracticeUI.Spacing.medium)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.gray.opacity(ListeningPracticeUI.Opacity.subtitleBackground))
        .clipShape(RoundedRectangle(cornerRadius: ListeningPracticeUI.Radius.row))
    }
}

#Preview {
    AudioPlayerCard(
        audioPlayer: AudioPlayerManager.shared,
        currentSubtitle: "This is a preview subtitle line that changes with audio time.",
        isTranscribingSubtitles: false,
        onPlayPause: {},
        onSeekBackward: {},
        onSeekForward: {},
        formatTime: { time in
            let minutes = Int(time) / 60
            let seconds = Int(time) % 60
            return String(format: "%d:%02d", minutes, seconds)
        }
    )
    .padding()
    .background(.gray.opacity(0.1))
}
