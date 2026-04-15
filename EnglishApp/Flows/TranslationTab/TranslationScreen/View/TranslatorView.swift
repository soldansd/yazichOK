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
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    @State private var vm = TranslatorViewModel()
    @FocusState private var isFocused: Bool
    @State private var languageSheet: LanguageSheet?
    @State private var autoTranslateTask: Task<Void, Never>?
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            ZStack {
                Rectangle()
                    .fill(colorPaletteManager.palette.background)
                    .ignoresSafeArea()
                
                VStack(spacing: 16) {
                    VStack(spacing: 20) {
                        sourceTextField
                        translationStateSection
                        
                        Spacer()
                    }
                    .padding()
                    .background(colorPaletteManager.palette.foreground)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding(.top, 16)
                    
                    bottomBar
                }
                .padding(.horizontal, 16)
                .padding(.bottom)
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
                    vm.isTranslating = true
                    let response = try await session.translate(vm.sourceText)
                    vm.applyTranslationResult(response.targetText)
                } catch {
                    vm.applyTranslationError(error)
                }
            }
            .onChange(of: vm.sourceText) { _, newValue in
                autoTranslateTask?.cancel()
                
                let trimmedValue = newValue.trimmingCharacters(in: .whitespacesAndNewlines)
                if trimmedValue.isEmpty {
                    vm.targetText = nil
                    vm.translationError = nil
                    vm.isTranslating = false
                    return
                }
                
                autoTranslateTask = Task {
                    try? await Task.sleep(for: .milliseconds(650))
                    if Task.isCancelled { return }
                    await MainActor.run {
                        vm.triggerTranslation()
                    }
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
            .onDisappear {
                autoTranslateTask?.cancel()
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
            
            if !vm.sourceText.isEmpty {
                Button {
                    vm.clearSourceText()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            
            if vm.isTranscribing {
                Button {
                    vm.stopTranscribing()
                } label: {
                    Image(systemName: "stop.circle")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(.red)
                }
            } else {
                Button {
                    vm.startTranscribing()
                } label: {
                    Image(systemName: "microphone.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(colorPaletteManager.palette.primary)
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
                    .foregroundStyle(colorPaletteManager.palette.primary)
            }
            .buttonStyle(.plain)
            .disabled(!vm.hasTargetText)
           
        }
        .padding(14)
        .padding(.top, 32)
    }
    
    private var translationStateSection: some View {
        Group {
            if vm.isTranslating {
                HStack(spacing: 8) {
                    ProgressView()
                    Text("Translating...")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 8)
            } else if let error = vm.translationError {
                VStack(alignment: .leading, spacing: 8) {
                    horizontalDivider
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.subheadline)
                }
            } else if let text = vm.targetText {
                VStack(alignment: .leading, spacing: 12) {
                    horizontalDivider
                    targetText(text)
                }
            }
        }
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
            //translateButton
        }
        .padding(4)
        .background(colorPaletteManager.palette.foreground)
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
                    .foregroundStyle(colorPaletteManager.palette.primary)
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
                    .foregroundStyle(colorPaletteManager.palette.primary)
            }
            .buttonStyle(.plain)
            
            Spacer()
            
            Button {
                languageSheet = .target
            } label: {
                Text(vm.targetLanguage.localizedLanguageName() ?? "")
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .foregroundStyle(colorPaletteManager.palette.primary)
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
                .foregroundStyle(colorPaletteManager.palette.foreground)
                .bold()
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(colorPaletteManager.palette.primary)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .disabled(!vm.canTranslate)
        .opacity(vm.canTranslate ? 1 : 0.5)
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
