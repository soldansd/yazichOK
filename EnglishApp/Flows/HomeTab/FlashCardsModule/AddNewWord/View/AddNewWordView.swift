//
//  AddNewWordView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct AddNewWordView: View {
    @EnvironmentObject var coordinator: HomeCoordinator
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    @StateObject private var viewModel: AddWordViewModel
    
    init(groupID: UUID) {
        _viewModel = StateObject(wrappedValue: AddWordViewModel(groupID: groupID))
    }

    var body: some View {
        ZStack {
            Rectangle()
                .fill(colorPaletteManager.palette.background)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    // Word field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Word")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        TextField("Enter new word", text: $viewModel.word)
                            .textFieldStyle(.roundedBorder)
                    }

                    // Translation field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Translation")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        TextField("Enter translation", text: $viewModel.translation)
                            .textFieldStyle(.roundedBorder)
                    }

                    // Example sentence field
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Example sentence")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            
                            Spacer()
                            
                            Text("Generate suggestion")
                                .gradientForeground(colors: [.purple, .pink, .blue])
                                .onTapGesture {
                                    Task {
                                        try await viewModel.generateExampleSentence()
                                    }
                                }
                        }


                        TextField("Write an example sentence", text: $viewModel.exampleSentence, axis: .vertical)
                            .textFieldStyle(.roundedBorder)
                            .lineLimit(3...6)
                    }

                    // Add button
                    Button {
                        saveWord()
                    } label: {
                        Text("Add to My Words")
                            .foregroundStyle(.white)
                            .font(.headline)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(viewModel.isValid ? colorPaletteManager.palette.primary : Color.gray)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(!viewModel.isValid || viewModel.isLoading)
                    .padding(.top)
                }
                .padding()
            }
            if viewModel.isLoading {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                ProgressView("Saving...")
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(radius: 10)
            }
        }
        .navigationBarBackButtonHidden()
        .navigationTitle("New Word")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    saveWord()
                }
                .foregroundStyle(colorPaletteManager.palette.primary)
                .disabled(!viewModel.isValid || viewModel.isLoading)
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                BackButtonToolbar()
            }
        }
    }

    private func saveWord() {
        guard viewModel.isValid else { return }
        viewModel.saveCard()
        coordinator.pop()
    }
}

#Preview {
    NavigationStack {
        AddNewWordView(groupID: UUID())
            .environmentObject(HomeCoordinator())
    }
}
