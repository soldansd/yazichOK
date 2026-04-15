//
//  ChatInputBar.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct ChatInputBar: View {
    @Binding var text: String
    let canSend: Bool
    let onSend: () -> Void
    
    var body: some View {
        HStack(spacing: ChatUI.Spacing.medium) {
            TextField(ChatUI.Text.inputPlaceholder, text: $text, axis: .vertical)
                .textFieldStyle(.plain)
                .lineLimit(1...4)
            
            Button(action: onSend) {
                Image(systemName: ChatUI.Symbol.send)
                    .font(.system(size: ChatUI.Layout.sendIconSize))
            }
            .disabled(!canSend)
        }
        .padding(.horizontal, ChatUI.Layout.rowPaddingHorizontal)
        .padding(.vertical, ChatUI.Spacing.small)
        .background(.ultraThickMaterial)
        .clipShape(Capsule())
        .padding([.horizontal, .top], ChatUI.Layout.rowPaddingHorizontal)
        .shadow(color: .black.opacity(0.15), radius: ChatUI.Layout.inputBarShadowRadius)
        .padding(.bottom)
    }
}
