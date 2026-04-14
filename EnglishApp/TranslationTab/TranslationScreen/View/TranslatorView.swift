//
//  TranslatorView.swift
//  EnglishApp
//
//  Created by Daniil on 27/03/2026.
//

import SwiftUI
import Translation

struct TranslatorView: View {
    
    @StateObject private var coordinator = TranslationCoordinator()
    @State private var vm = TranslatorViewModel()
    @FocusState private var isFocused: Bool
    @State private var languageSheet: LanguageSheet?
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            ZStack {
                Rectangle()
                    .fill(.appBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 16) {
                    VStack(spacing: 20) {
                        sourceTextField
                        
                        // Output
                        if let text = vm.targetText {
                            VStack(alignment: .leading, spacing: 12) {
                                horizontalDivider
                                targetText(text)
                            }
                        }
                        
                        Spacer()
                    }
                    .padding()
                    .background(.appForeground)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding(.top, 16)
                    
                    bottomBar
                }
                .padding(.horizontal, 16)
                .onTapGesture {
                    // Dismiss keyboard when tapping outside the text field
                    isFocused = false
                }
            }
            .navigationDestination(for: TranslationScreen.self) { destination in
                switch destination {
                case .chat:
                    ChatView()
                case .camera:
                    LiveVideoPreview()
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Button {
                            coordinator.push(.camera)
                        } label: {
                            Label("Camera", systemImage: "camera")
                        }
                        
                        Button {
                            coordinator.push(.chat)
                        } label: {
                            Label("Chat", systemImage: "chart.bar.horizontal.page")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
            .translationTask(vm.translationConfiguration) { session in
                do {
                    let response = try await session.translate(vm.sourceText)
                    vm.targetText = response.targetText
                } catch {
                    
                }
            }
            .onChange(of: isFocused) { oldValue, newValue in
                if oldValue, !newValue {
                    if vm.sourceText.isEmpty {
                        vm.targetText = nil
                    } else {
                        vm.triggerTranslation()
                    }
                }
            }
            .sheet(item: $languageSheet) { languageSheet in
                LanguageChoiceView(selectedLanguage: languageSheet == .source ? $vm.sourceLanguage : $vm.targetLanguage)
            }
        }
    }
    
    private var sourceTextField: some View {
        HStack(alignment: .top) {
            // Input
            TextField("Enter text", text: $vm.sourceText, axis: .vertical)
                .lineLimit(1...10)
                .focused($isFocused)
                .font(.title2)
                .textFieldStyle(.plain)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            if vm.isTranscribing {
                Button {
                    vm.stopTranscribing()
                } label: {
                    Image(systemName: "stop.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(.darkBlue)
                }
            } else {
                Button {
                    vm.startTranscribing()
                } label: {
                    Image(systemName: "microphone.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(.darkBlue)
                }
            }
        }
        .padding(14)
        .padding(.bottom, 32)
    }
    
    private func targetText(_ text: String) -> some View {
        HStack(alignment: .top) {
            Text(verbatim: text)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.darkCyan)
                .font(.title2)
            
            Button {
                vm.voiceOverTargetText()
            } label: {
                Image(systemName: "speaker.wave.2.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(.darkBlue)
            }
           
        }
        .padding(14)
        .padding(.top, 32)
    }
    
    private var horizontalDivider: some View {
        HStack {
            Spacer()
            Rectangle()
                .frame(width: 100, height: 4)
                .clipShape(RoundedRectangle(cornerRadius: 2))
            Spacer()
        }
        .foregroundStyle(.pastelCyan)
    }
    
    private var bottomBar: some View {
        VStack {
            languageChoice
            translateButton
        }
        .padding(4)
        .background(.appForeground)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    
    private var languageChoice: some View {
        // Language pickers + swap
        HStack(spacing: 12) {
            Spacer()
                      
            Button {
                languageSheet = .source
            } label: {
                Text(vm.sourceLanguage.localizedLanguageName() ?? "")
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .foregroundStyle(.darkBlue)
                    .font(.title2)
                    .fontWeight(.medium)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            
            Spacer()
            
            Button {
                vm.swapLanguages()
            } label: {
                Image(systemName: "repeat")
                    .frame(width: 32, height: 32)
                    .foregroundStyle(.darkBlue)
            }
            .buttonStyle(.plain)
            
            Spacer()
            
            Button {
                languageSheet = .target
            } label: {
                Text(vm.targetLanguage.localizedLanguageName() ?? "")
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .foregroundStyle(.darkBlue)
                    .font(.title2)
                    .fontWeight(.medium)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
    
    private var translateButton: some View {
        // Action
        Button {
            vm.triggerTranslation()
        } label: {
            Text("Translate")
                .foregroundStyle(.appForeground)
                .bold()
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(.darkBlue)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .padding([.horizontal, .bottom])
        .buttonStyle(.plain)
    }
}

private enum LanguageSheet: String, Identifiable {
    case source
    case target
    
    var id: String {
        rawValue
    }
}


#Preview {
    TranslatorView()
}
