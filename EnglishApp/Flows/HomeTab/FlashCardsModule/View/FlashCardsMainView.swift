//
//  FlashCardsMainView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct FlashCardsMainView: View {
    @EnvironmentObject var coordinator: HomeCoordinator
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    @StateObject private var viewModel = FlashCardsViewModel()

    var body: some View {
        ZStack {
            Rectangle()
                .fill(colorPaletteManager.palette.background)
                .ignoresSafeArea()

            VStack {
                if viewModel.isLoading {
                    ProgressView("Loading groups...")
                        .padding()
                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 10) {
                        Text("Failed to load groups")
                            .foregroundStyle(.red)
                        Text(error)
                            .foregroundStyle(.secondary)
                        Button("Retry") {
                            viewModel.loadGroups()
                        }
                        .padding(.top, 8)
                    }
                    .padding()
                } else if viewModel.groups.isEmpty {
                    emptyState
                } else {
                    groupsList
                }
            }
        }
        .navigationBarBackButtonHidden()
        .navigationTitle("Flashcards")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    coordinator.push(.addNewWordsGroup)
                } label: {
                    Image(systemName: "plus")
                        .foregroundStyle(.darkPurple)
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                BackButtonToolbar()
            }
        }
        .onAppear {
            viewModel.loadGroups()
        }
    }

    private var groupsList: some View {
        ScrollView {
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 40),
                GridItem(.flexible(), spacing: 40)
            ], spacing: 40) {
                ForEach(viewModel.groups) { group in
                    WordGroupCardView(group: group)
                        .onTapGesture {
                            coordinator.push(.flashcardsCollectionScreen(groupID: group.id))
                        }
                        .contextMenu {
                            Button(role: .destructive) {
                                viewModel.deleteGroup(group)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                }
            }
            .padding(.top)
            .padding(.horizontal, 40)
            .padding(.bottom, 80) // Space for floating button
        }
    }

    private var emptyState: some View {
        VStack(spacing: 20) {
            Image(systemName: "folder.badge.plus")
                .font(.system(size: 60))
                .foregroundStyle(.darkPurple)

            Text("No word groups yet")
                .font(.title2)
                .bold()

            Text("Create a group to start adding flashcards")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button {
                coordinator.push(.addNewWordsGroup)
            } label: {
                Text("Create First Group")
                    .foregroundStyle(.white)
                    .padding()
                    .background(.darkPurple)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
    }
}

#Preview {
    NavigationStack {
        FlashCardsMainView()
            .environmentObject(HomeCoordinator())
    }
}
