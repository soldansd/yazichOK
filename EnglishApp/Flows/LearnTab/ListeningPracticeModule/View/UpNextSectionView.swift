//
//  UpNextSectionView.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct UpNextSectionView: View {
    let upcomingAudio: [AudioMaterial]
    let currentAudioID: String?
    let onSelectAudio: (AudioMaterial) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: ListeningPracticeUI.Spacing.medium) {
            Text(ListeningPracticeUI.Text.upNext)
                .font(.headline)
                .padding(.horizontal)
            
            VStack(spacing: ListeningPracticeUI.Spacing.small) {
                ForEach(upcomingAudio) { audio in
                    Button {
                        onSelectAudio(audio)
                    } label: {
                        AudioListItemView(
                            audio: audio,
                            isSelected: currentAudioID == audio.id
                        )
                    }
                    .buttonStyle(.plain)
                    .disabled(audio.isLocked)
                    .opacity(audio.isLocked ? ListeningPracticeUI.Opacity.disabledRow : 1.0)
                }
            }
            .padding(.horizontal)
        }
    }
}
