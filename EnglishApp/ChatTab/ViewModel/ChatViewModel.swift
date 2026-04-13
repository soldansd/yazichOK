import Foundation

enum ChatRole {
    case user
    case assistant
}

struct ChatMessage: Identifiable, Equatable {
    let id = UUID()
    let role: ChatRole
    let text: String
    
    /// Optional short grammar-related feedback for the message.
    let grammarFeedback: String?
}

@MainActor
final class ChatViewModel: ObservableObject {
    
    @Published var messages: [ChatMessage] = []
    @Published var inputText: String = ""
    
    var canSend: Bool {
        !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    init() {
        seedWelcomeMessage()
    }
    
    func sendMessage() {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        let userMessage = ChatMessage(
            role: .user,
            text: trimmed,
            grammarFeedback: nil
        )
        
        messages.append(userMessage)
        inputText = ""
        
        // For now we just simulate a simple assistant reply.
        // Later this can be replaced with a real grammar-checking backend.
        let feedbackText = "We'll review your sentence and highlight grammar improvements here."
        let assistantMessage = ChatMessage(
            role: .assistant,
            text: "Thanks for your sentence! 🎯",
            grammarFeedback: feedbackText
        )
        
        messages.append(assistantMessage)
    }
    
    private func seedWelcomeMessage() {
        let welcome = ChatMessage(
            role: .assistant,
            text: "Practice your English grammar by typing sentences below. I’ll give you feedback and suggestions.",
            grammarFeedback: nil
        )
        messages = [welcome]
    }
}

