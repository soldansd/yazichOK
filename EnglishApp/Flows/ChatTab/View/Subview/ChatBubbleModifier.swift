//
//  ChatBubbleModifier.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct ChatBubbleModifier: ViewModifier {
    let role: ChatRole
    let assistantColor: Color
    
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, ChatUI.Layout.bubbleHorizontalPadding)
            .padding(.vertical, ChatUI.Spacing.small)
            .background(
                RoundedRectangle(cornerRadius: ChatUI.Radius.bubble, style: .continuous)
                    .fill(role == .assistant ? assistantColor : Color.pastelCyan)
            )
    }
}
