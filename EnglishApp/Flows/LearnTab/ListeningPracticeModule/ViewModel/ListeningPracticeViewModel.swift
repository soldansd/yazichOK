//
//  ListeningPracticeViewModel.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import Foundation
import Combine

@MainActor
class ListeningPracticeViewModel: ObservableObject {
    @Published var audioMaterials: [AudioMaterial] = []
    @Published var currentAudio: AudioMaterial?
    @Published var upcomingAudio: [AudioMaterial] = []
    @Published var currentSubtitle: String = ""
    @Published var isTranscribingSubtitles: Bool = false
    @Published var transcriptionError: String?

    private let audioPlayer = AudioPlayerManager.shared
    private let transcriptionManager = AudioTranscriptionManager()
    private var subtitleCues: [SubtitleCue] = []
    private var transcriptionTask: Task<Void, Never>?
    private var cancellables = Set<AnyCancellable>()
    
    deinit {
        transcriptionTask?.cancel()
    }

    init() {
        loadAudioMaterials()
        observeAudioPlayer()
    }

    private func loadAudioMaterials() {
        audioMaterials = AudioMaterial.mockAudioMaterials
        upcomingAudio = audioMaterials

        // Auto-select first unlocked audio
        if let firstAudio = audioMaterials.first(where: { !$0.isLocked }) {
            selectAudio(firstAudio)
        }
    }

    private func observeAudioPlayer() {
        audioPlayer.$currentAudio
            .assign(to: &$currentAudio)
        
        audioPlayer.$currentTime
            .sink { [weak self] time in
                self?.updateSubtitle(for: time)
            }
            .store(in: &cancellables)
    }

    func selectAudio(_ audio: AudioMaterial) {
        guard !audio.isLocked else { return }

        currentAudio = audio
        transcriptionError = nil
        subtitleCues = []
        currentSubtitle = ""
        transcriptionTask?.cancel()
        audioPlayer.loadAudio(audio)
    }

    func togglePlayPause() {
        if audioPlayer.isPlaying {
            audioPlayer.pause()
        } else {
            audioPlayer.play()
            
            // Start subtitle generation only when user actually starts playback.
            if subtitleCues.isEmpty, transcriptionTask == nil, let currentAudio {
                startTranscription(for: currentAudio)
            }
        }
    }
    
    func stopTranscription() {
        transcriptionTask?.cancel()
        transcriptionTask = nil
        isTranscribingSubtitles = false
    }

    func seekBackward() {
        audioPlayer.seekBackward(by: 10)
    }

    func seekForward() {
        audioPlayer.seekForward(by: 10)
    }

    func getCompletedCount() -> Int {
        // Mock implementation - in a real app, this would track completed audio
        return 3
    }

    func getTotalCount() -> Int {
        return audioMaterials.count
    }

    func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    private func startTranscription(for audio: AudioMaterial) {
        guard let filename = audio.filename else { return }
        let resourceName = filename.replacingOccurrences(of: ".mp3", with: "")
        
        guard let fileURL = Bundle.main.url(forResource: resourceName, withExtension: "mp3") else {
            transcriptionError = "Audio file not found in bundle for subtitles."
            return
        }
        
        isTranscribingSubtitles = true
        transcriptionTask = Task { [weak self] in
            guard let self else { return }
            defer {
                transcriptionTask = nil
                isTranscribingSubtitles = false
            }
            
            do {
                let cues = try await transcriptionManager.transcribeAudioFile(at: fileURL)
                
                if Task.isCancelled { return }
                
                subtitleCues = cues
                transcriptionError = nil
                updateSubtitle(for: audioPlayer.currentTime)
            } catch {
                if Task.isCancelled { return }
                
                subtitleCues = []
                currentSubtitle = ""
                transcriptionError = error.localizedDescription
            }
        }
    }
    
    private func updateSubtitle(for currentTime: TimeInterval) {
        guard !subtitleCues.isEmpty else {
            currentSubtitle = ""
            return
        }
        
        if let activeCue = subtitleCues.first(where: { currentTime >= $0.startTime && currentTime < $0.endTime }) {
            currentSubtitle = activeCue.text
        } else {
            currentSubtitle = ""
        }
    }
}
