//
//  AudioListItemView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct AudioListItemView: View {
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    let audio: AudioMaterial
    let isSelected: Bool

    var body: some View {
        HStack(spacing: ListeningPracticeUI.Spacing.large) {
            Image(systemName: ListeningPracticeUI.Symbol.speaker)
                .foregroundStyle(
                    isSelected
                        ? colorPaletteManager.palette.primary
                        : colorPaletteManager.palette.secondary
                )
                .frame(width: ListeningPracticeUI.Size.speakerIconWidth)

            VStack(alignment: .leading, spacing: ListeningPracticeUI.Spacing.xSmall) {
                Text(audio.title)
                    .font(.body)
                    .foregroundStyle(.primary)

                Text(audio.durationFormatted)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if audio.isLocked {
                Image(systemName: ListeningPracticeUI.Symbol.lock)
                    .foregroundStyle(colorPaletteManager.palette.secondary)
                    .font(.caption)
            }
        }
        .padding()
        .background(
            isSelected
            ? colorPaletteManager.palette.secondary.opacity(ListeningPracticeUI.Opacity.selectedRowBackground)
            : colorPaletteManager.palette.foreground
        )
        .clipShape(RoundedRectangle(cornerRadius: ListeningPracticeUI.Radius.row))
    }
}

#Preview {
    VStack(spacing: ListeningPracticeUI.Spacing.medium) {
        AudioListItemView(
            audio: AudioMaterial.mockAudioMaterials[0],
            isSelected: true
        )

        AudioListItemView(
            audio: AudioMaterial.mockAudioMaterials[1],
            isSelected: false
        )
    }
    .padding()
}
