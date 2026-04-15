//
//  MessageRowView.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct MessageRowView: View {
    let message: ChatMessage
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    
    var body: some View {
        HStack(alignment: .top) {
            if message.role == .assistant {
                assistantAvatar
                bubble
                Spacer(minLength: ChatUI.Layout.bubbleMinSpacer)
            } else {
                Spacer(minLength: ChatUI.Layout.bubbleMinSpacer)
                bubble
            }
        }
    }
    
    private var assistantAvatar: some View {
        Image(systemName: ChatUI.Symbol.assistantAvatar)
            .imageScale(.large)
            .padding(ChatUI.Spacing.xSmall)
            .background(colorPaletteManager.palette.foreground)
            .clipShape(Circle())
    }
    
    private var bubble: some View {
        VStack(alignment: .leading, spacing: ChatUI.Spacing.xSmall) {
            Text(.init(message.text))
                .font(.body)
            
            if let feedback = message.grammarFeedback, !feedback.isEmpty {
                Text(feedback)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .chatBubbleStyle(
            role: message.role,
            assistantColor: colorPaletteManager.palette.foreground
        )
    }
}
