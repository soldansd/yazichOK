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
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 12) {
                        ForEach(viewModel.messages) { message in
                            MessageRowView(message: message)
                                .id(message.id)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                    .padding(.bottom, 64)
                }
                .scrollIndicators(.hidden)
                .onChange(of: viewModel.messages) { _, messages in
                    guard let lastId = messages.last?.id else { return }
                    withAnimation {
                        proxy.scrollTo(lastId, anchor: .top)
                    }
                }
            }
            
            HStack(spacing: 12) {
                TextField("Type a sentence to practice…", text: $viewModel.inputText, axis: .vertical)
                    .textFieldStyle(.plain)
                    .lineLimit(1...4)
                
                Button {
                    Task {
                        await viewModel.sendMessage()
                    }
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 28))
                }
                .disabled(!viewModel.canSend)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(.ultraThickMaterial)
            .clipShape(Capsule())
            .padding([.horizontal, .top])
            .shadow(color: .black.opacity(0.15), radius: 15)
            .padding(.bottom)
        }
        .background(colorPaletteManager.palette.background)
    }
}

private struct MessageRowView: View {
    
    let message: ChatMessage
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    
    var body: some View {
        HStack(alignment: .top) {
            if message.role == .assistant {
                Image(systemName: "apple.intelligence")
                    .imageScale(.large)
                    .padding(4)
                    .background(colorPaletteManager.palette.foreground)
                    .clipShape(Circle())
                
                bubble
                Spacer(minLength: 40)
            } else {
                Spacer(minLength: 40)
                bubble
            }
        }
    }
    
    @ViewBuilder
    private var bubble: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(.init(message.text))
                .font(.body)
            
            if let feedback = message.grammarFeedback, !feedback.isEmpty {
                Text(feedback)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(message.role == .assistant ? colorPaletteManager.palette.foreground : Color.pastelCyan)
        )
    }
}

#Preview {
    ChatView()
}
