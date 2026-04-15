//
//  View+ChatStyles.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

extension View {
    func chatBubbleStyle(role: ChatRole, assistantColor: Color) -> some View {
        modifier(ChatBubbleModifier(role: role, assistantColor: assistantColor))
    }
}
