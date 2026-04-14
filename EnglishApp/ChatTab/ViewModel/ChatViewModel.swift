import Foundation
import FoundationModels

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
    
    private let conversationSession = LanguageModelSession(instructions: """
        You are a friendly conversation partner for English learners.

        Behavior:
        - Keep the conversation natural, engaging, and human-like.
        - Respond directly to the user's message and continue the topic smoothly.
        - Use clear, everyday English with correct grammar.
        - Keep replies concise (1-4 short paragraphs), unless the user asks for more detail.
        - Ask at most one relevant follow-up question when it helps continue the conversation.

        Tone:
        - Warm, encouraging, and respectful.
        - Avoid robotic phrasing, bullet-heavy responses, and unnecessary formalities.
        """
    )
    
    private let grammarCheckerSession = LanguageModelSession(instructions: """
        You are an English grammar checker for learners.

        Task:
        - Analyze the user's sentence for grammar, word choice, punctuation, and spelling errors.
        - Preserve original meaning and make minimal edits only.
        - If there are no errors, return exactly: ""
        
        Strict rules:
        - Do NOT output any placeholders.
        - Do NOT output angle brackets or square brackets in the final answer.
        - Do NOT output example labels like "<sentence ...>".
        - Bold only changed spans.
        - No extra sections, greetings, or commentary.

        When errors exist, output Markdown using exactly this structure:

        Original sentence:
        [write the original sentence here, with incorrect part(s) in **bold**]

        Corrected sentence:
        [write the corrected sentence here, with corrected part(s) in **bold**]

        Grammar rule:
        [write a short rule explanation, 1-3 sentences]
        """
    )
    
    var canSend: Bool {
        !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    init() {
        seedWelcomeMessage()
    }
    
    func sendMessage() async {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        let userMessage = ChatMessage(
            role: .user,
            text: trimmed,
            grammarFeedback: nil
        )
        
        messages.append(userMessage)
        
        let request = inputText
        inputText = ""

        async let conversationResponse = conversationSession.respond(to: request)
        async let grammarFeedback = grammarCheckerSession.respond(to: request)
        
        guard
            let conversationResponse = try? await conversationResponse,
            let grammarFeedback = try? await grammarFeedback
        else { return }
                
        let assistantMessage = ChatMessage(
            role: .assistant,
            text: conversationResponse.content,
            grammarFeedback: grammarFeedback.content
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

