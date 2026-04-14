//
//  SubtitleCue.swift
//  EnglishApp
//
//  Created by Daniil on 14/04/2026.
//

import Foundation

struct SubtitleCue: Identifiable, Hashable {
    let id = UUID()
    let startTime: TimeInterval
    let endTime: TimeInterval
    let text: String
}
