//
//  ListeningPracticeUI.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

enum ListeningPracticeUI {
    enum Spacing {
        static let xSmall: CGFloat = 4
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let section: CGFloat = 20
        static let listBottomPadding: CGFloat = 32
    }
    
    enum Radius {
        static let bar: CGFloat = 4
        static let row: CGFloat = 12
        static let card: CGFloat = 16
    }
    
    enum Size {
        static let progressBarHeight: CGFloat = 6
        static let speakerIconWidth: CGFloat = 24
        static let artworkContainer: CGFloat = 120
        static let artworkIcon: CGFloat = 60
        static let playPauseButton: CGFloat = 64
        static let playbackControlsSpacing: CGFloat = 40
    }
    
    enum Opacity {
        static let track: CGFloat = 0.2
        static let artworkBackground: CGFloat = 0.1
        static let subtitleBackground: CGFloat = 0.08
        static let cardShadow: CGFloat = 0.05
        static let selectedRowBackground: CGFloat = 0.25
        static let disabledRow: CGFloat = 0.6
    }
    
    enum Text {
        static let screenTitle = "Listening Practice"
        static let nowPlaying = "Now Playing"
        static let subtitles = "Subtitles"
        static let generatingSubtitles = "Generating subtitles..."
        static let progress = "Progress"
        static let upNext = "Up Next"
    }
    
    enum Symbol {
        static let speaker = "speaker.wave.2.fill"
        static let lock = "lock.fill"
        static let waveform = "waveform.circle"
        static let waveformFill = "waveform.circle.fill"
        static let backward = "backward.fill"
        static let forward = "forward.fill"
        static let pause = "pause.fill"
        static let play = "play.fill"
    }
}
