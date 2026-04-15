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
                
                VStack(spacing: TranslationUI.Spacing.large) {
                    VStack(spacing: TranslationUI.Spacing.section) {
                        sourceTextField
                        translationStateSection
                        
                        Spacer()
                    }
                    .translationCardStyle(background: colorPaletteManager.palette.foreground)
                    .padding(.top, TranslationUI.Spacing.large)
                    
                    bottomBar
                }
                .padding(.horizontal, TranslationUI.Layout.horizontalPadding)
                .padding(.bottom)
                .onTapGesture {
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
                            Label(TranslationUI.Text.camera, systemImage: TranslationUI.Symbol.camera)
                        }
                        
                        Button {
                            coordinator.push(.chat)
                        } label: {
                            Label(TranslationUI.Text.chat, systemImage: TranslationUI.Symbol.chat)
                        }
                    } label: {
                        Image(systemName: TranslationUI.Symbol.menu)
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
            TextField(TranslationUI.Text.enterText, text: $vm.sourceText, axis: .vertical)
                .lineLimit(1...10)
                .focused($isFocused)
                .font(.title2)
                .textFieldStyle(.plain)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            if !vm.sourceText.isEmpty {
                Button {
                    vm.clearSourceText()
                } label: {
                    Image(systemName: TranslationUI.Symbol.clear)
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            
            if vm.isTranscribing {
                Button {
                    vm.stopTranscribing()
                } label: {
                    Image(systemName: TranslationUI.Symbol.stop)
                        .resizable()
                        .scaledToFit()
                        .frame(width: TranslationUI.Size.icon, height: TranslationUI.Size.icon)
                        .foregroundStyle(.red)
                }
            } else {
                Button {
                    vm.startTranscribing()
                } label: {
                    Image(systemName: TranslationUI.Symbol.microphone)
                        .resizable()
                        .scaledToFit()
                        .frame(width: TranslationUI.Size.icon, height: TranslationUI.Size.icon)
                        .foregroundStyle(colorPaletteManager.palette.primary)
                }
            }
        }
        .padding(TranslationUI.Layout.inputVerticalPadding)
        .padding(.bottom, TranslationUI.Layout.sourceBottomPadding)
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
                Image(systemName: TranslationUI.Symbol.speaker)
                    .resizable()
                    .scaledToFit()
                    .frame(width: TranslationUI.Size.icon, height: TranslationUI.Size.icon)
                    .foregroundStyle(colorPaletteManager.palette.primary)
            }
            .buttonStyle(.plain)
            .disabled(!vm.hasTargetText)
           
        }
        .padding(TranslationUI.Layout.inputVerticalPadding)
        .padding(.top, TranslationUI.Layout.translatedTopPadding)
    }
    
    private var translationStateSection: some View {
        Group {
            if vm.isTranslating {
                HStack(spacing: TranslationUI.Spacing.small) {
                    ProgressView()
                    Text(TranslationUI.Text.translating)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, TranslationUI.Spacing.small)
            } else if let error = vm.translationError {
                VStack(alignment: .leading, spacing: TranslationUI.Spacing.small) {
                    horizontalDivider
                    Text(error)
                        .foregroundStyle(.red)
                        .font(.subheadline)
                }
            } else if let text = vm.targetText {
                VStack(alignment: .leading, spacing: TranslationUI.Spacing.medium) {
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
                .frame(width: TranslationUI.Size.dividerWidth, height: TranslationUI.Size.dividerHeight)
                .clipShape(RoundedRectangle(cornerRadius: TranslationUI.Radius.divider))
            Spacer()
        }
        .foregroundStyle(.pastelCyan)
    }
    
    private var bottomBar: some View {
        VStack {
            languageChoice
            //translateButton
        }
        .padding(TranslationUI.Spacing.xSmall)
        .background(colorPaletteManager.palette.foreground)
        .clipShape(RoundedRectangle(cornerRadius: TranslationUI.Radius.card))
    }
    
    private var languageChoice: some View {
        HStack(spacing: TranslationUI.Spacing.medium) {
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
                    .padding(.horizontal, TranslationUI.Spacing.medium)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            
            Spacer()
            
            Button {
                vm.swapLanguages()
            } label: {
                Image(systemName: TranslationUI.Symbol.swap)
                    .frame(width: TranslationUI.Size.swapIcon, height: TranslationUI.Size.swapIcon)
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
                    .padding(.horizontal, TranslationUI.Spacing.medium)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
    }
    
    private var translateButton: some View {
        Button {
            vm.triggerTranslation()
        } label: {
            Text(TranslationUI.Text.translate)
                .foregroundStyle(colorPaletteManager.palette.foreground)
                .bold()
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(colorPaletteManager.palette.primary)
                .clipShape(RoundedRectangle(cornerRadius: TranslationUI.Radius.cta))
        }
        .disabled(!vm.canTranslate)
        .opacity(vm.canTranslate ? 1 : 0.5)
        .padding([.horizontal, .bottom], TranslationUI.Spacing.medium)
        .buttonStyle(.plain)
    }
}
#Preview {
    TranslatorView()
}
