//
//  AddNewWordsGroupView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI
import Lottie

struct AddNewWordsGroupView: View {
    @EnvironmentObject var coordinator: HomeCoordinator
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    @StateObject private var wordsVM = AddNewWordsGroupViewModel()
    @FocusState private var isTextFieldFocused: Bool

    private let storage = FlashCardStorage.shared

    var body: some View {
        ZStack {
            Rectangle()
                .fill(colorPaletteManager.palette.background)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Group Name")
                            .bold()
                            .font(.title3)
                            .foregroundStyle(.primary)

                        TextField("Enter group name", text: $wordsVM.wordsGroup.name)
                            .textFieldStyle(.plain)
                            .padding(.vertical, 8)
                            .background(colorPaletteManager.palette.foreground)
                            .focused($isTextFieldFocused)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .padding()
                    
                    groupImage

                    Button {
                        Task {
                            await wordsVM.saveNewGroup()
                            coordinator.pop()
                        }
                    } label: {
                        if wordsVM.isUploading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .frame(height: 24)
                        } else {
                            Text("Save")
                                .bold()
                                .foregroundStyle(.white)
                                .font(.headline)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(
                                    validInput
                                        ? colorPaletteManager.palette.primary
                                        : colorPaletteManager.palette.secondary
                                )
                                .clipShape(.rect(corners: .concentric))
                        }
                    }
                    .disabled(!validInput || wordsVM.isUploading)
                }
                .padding(8)
                .background(colorPaletteManager.palette.foreground)
                .clipShape(RoundedRectangle(cornerRadius: 32))
                .padding(.horizontal, 8)
                .containerShape(
                    .rect(cornerRadius: 32)
                )
                .padding(.top)
                .shadow(color: .black.opacity(0.15), radius: 25)
            }
            .scrollIndicators(.hidden)
        }
        .navigationBarBackButtonHidden()
        .navigationTitle("New Group")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                BackButtonToolbar()
            }
        }
        .onAppear {
            isTextFieldFocused = true
        }
    }
    
    @ViewBuilder
    private var groupImage: some View {
        Group {
            if wordsVM.isGeneratingImage {
                RoundedRectangle(cornerRadius: 12)
                    .fill(colorPaletteManager.palette.foreground)
                    .overlay {
                        LottieView(animation: .named("loading_text"))
                            .playing(loopMode: .loop)
                    }
            } else if let data = wordsVM.wordsGroup.image, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .onTapGesture {
                        Task {
                            try await wordsVM.generateImage()
                        }
                    }
            } else {
                Button {
                    Task {
                        try await wordsVM.generateImage()
                    }
                } label: {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(colorPaletteManager.palette.foreground)
                        .overlay {
                            Text("Generate group image")
                                .gradientForeground(colors: [.purple, .pink, .blue])
                        }
                }
            }
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(contentMode: .fit)
        .padding()
    }
    
    private var validInput: Bool {
        !wordsVM.wordsGroup.name.isEmpty && wordsVM.wordsGroup.image != nil
    }
}

#Preview {
    NavigationStack {
        AddNewWordsGroupView()
            .environmentObject(HomeCoordinator())
    }
}

