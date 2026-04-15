//
//  ChatView.swift
//  EnglishApp
//
//  Created by Daniil on 31/03/2026.
//

import SwiftUI

struct ChatView: View {
    
    @StateObject private var viewModel = ChatViewModel()
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    
    var body: some View {
        ZStack(alignment: .bottom) {
            messagesList
            inputBar
        }
        .background(colorPaletteManager.palette.background)
    }
    
    private var messagesList: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(alignment: .leading, spacing: ChatUI.Spacing.medium) {
                    ForEach(viewModel.messages) { message in
                        MessageRowView(message: message)
                            .id(message.id)
                    }
                }
                .padding(.horizontal, ChatUI.Layout.rowPaddingHorizontal)
                .padding(.top, ChatUI.Layout.rowTopPadding)
                .padding(.bottom, ChatUI.Layout.rowBottomPadding)
            }
            .scrollIndicators(.hidden)
            .onChange(of: viewModel.messages) { _, messages in
                guard let lastId = messages.last?.id else { return }
                withAnimation {
                    proxy.scrollTo(lastId, anchor: .top)
                }
            }
        }
    }
    
    private var inputBar: some View {
        ChatInputBar(
            text: $viewModel.inputText,
            canSend: viewModel.canSend
        ) {
            Task {
                await viewModel.sendMessage()
            }
        }
    }
}

#Preview {
    ChatView()
}
