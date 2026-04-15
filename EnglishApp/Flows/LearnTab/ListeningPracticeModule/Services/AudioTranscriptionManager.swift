//
//  AudioTranscriptionManager.swift
//  EnglishApp
//
//  Created by Daniil on 14/04/2026.
//

import Foundation
import Speech

enum AudioTranscriptionError: LocalizedError {
    case recognizerUnavailable
    case notAuthorized
    case couldNotCreateRequest
    
    var errorDescription: String? {
        switch self {
        case .recognizerUnavailable:
            return "Speech recognizer is unavailable for selected language."
        case .notAuthorized:
            return "Speech recognition permission was not granted."
        case .couldNotCreateRequest:
            return "Unable to create speech recognition request."
        }
    }
}

final class AudioTranscriptionManager {
    
    func transcribeAudioFile(at url: URL, locale: Locale = Locale(identifier: "en-US")) async throws -> [SubtitleCue] {
        guard await requestAuthorizationIfNeeded() else {
            throw AudioTranscriptionError.notAuthorized
        }
        
        guard let recognizer = SFSpeechRecognizer(locale: locale), recognizer.isAvailable else {
            throw AudioTranscriptionError.recognizerUnavailable
        }
        
        let request = SFSpeechURLRecognitionRequest(url: url)
        request.shouldReportPartialResults = false
        request.requiresOnDeviceRecognition = false
        
        let taskHolder = RecognitionTaskHolder()
        let continuationState = ContinuationState()
        
        return try await withTaskCancellationHandler {
            try await withCheckedThrowingContinuation { continuation in
                taskHolder.task = recognizer.recognitionTask(with: request) { result, error in
                    if let error {
                        continuationState.resumeOnce {
                            continuation.resume(throwing: error)
                        }
                        return
                    }
                    
                    guard let result, result.isFinal else { return }
                    
                    let subtitleCues = result.bestTranscription.segments.compactMap { segment -> SubtitleCue? in
                        let text = segment.substring.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !text.isEmpty else { return nil }
                        
                        return SubtitleCue(
                            startTime: segment.timestamp,
                            endTime: segment.timestamp + segment.duration,
                            text: text
                        )
                    }
                    
                    continuationState.resumeOnce {
                        continuation.resume(returning: self.mergeNearby(subtitleCues))
                    }
                }
            }
        } onCancel: {
            taskHolder.task?.cancel()
        }
    }
    
    private func requestAuthorizationIfNeeded() async -> Bool {
        await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(returning: status == .authorized)
            }
        }
    }
    
    private func mergeNearby(
        _ cues: [SubtitleCue],
        maxGap: TimeInterval = 0.25,
        maxCueDuration: TimeInterval = 3.0
    ) -> [SubtitleCue] {
        guard !cues.isEmpty else { return [] }

        var merged: [SubtitleCue] = []
        var current = cues[0]

        for cue in cues.dropFirst() {
            let gap = cue.startTime - current.endTime
            let mergedDuration = cue.endTime - current.startTime

            let canMergeByGap = gap <= maxGap
            let canMergeByDuration = mergedDuration <= maxCueDuration

            if canMergeByGap && canMergeByDuration {
                current = SubtitleCue(
                    startTime: current.startTime,
                    endTime: cue.endTime,
                    text: current.text + " " + cue.text
                )
            } else {
                merged.append(current)
                current = cue
            }
        }

        merged.append(current)
        return merged
    }
}

private final class RecognitionTaskHolder {
    var task: SFSpeechRecognitionTask?
}

private final class ContinuationState {
    private let lock = NSLock()
    private var hasResumed = false
    
    func resumeOnce(_ resumeBlock: () -> Void) {
        lock.lock()
        defer { lock.unlock() }
        
        guard !hasResumed else { return }
        hasResumed = true
        resumeBlock()
    }
}
