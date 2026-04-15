//
//  HomeView.swift
//  EnglishApp
//
//  Created by Даниил Соловьев on 13/04/2025.
//

import SwiftUI

struct HomeView: View {

    @StateObject private var homeCoordinator = HomeCoordinator()
    @StateObject private var homeVM = HomeViewModel()
    @StateObject private var flashCardStorage = FlashCardStorage.shared
    
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    
    var body: some View {
        NavigationStack(path: $homeCoordinator.path) {
            ZStack {
                Rectangle()
                    .fill(colorPaletteManager.palette.background)
                    .ignoresSafeArea()
                
                VStack {
                    Picker("Theme", selection: Binding(
                        get: { colorPaletteManager.palette },
                        set: { colorPaletteManager.setPaletteWithAnimation($0) }
                    )) {
                        ForEach(PaletteType.allCases, id: \.self) { type in
                            Label {
                                Text(type.rawValue)
                            } icon: {
                                SegmentedColorCircle(colors: [type.palette.secondary, type.palette.primary])
                            }
                            .tag(type.palette)
                        }
                    }
                    .pickerStyle(.wheel)
                    
                    speachAssesment
                        .padding(.top, 36)

                    flashcardsSection

                    if !homeVM.articles.isEmpty {
                        HStack {
                            Text("Recommended Articles")
                            Spacer()
                            Button {
                                homeCoordinator.push(.articlesPreview)
                            } label: {
                                Text("See all")
                                    .foregroundStyle(colorPaletteManager.palette.primary)
                                    .bold()
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top)
                        
                        ScrollView {
                            ForEach(homeVM.articles.prefix(3)) { article in
                                Button {
                                    homeCoordinator.push(.article(id: article.id))
                                } label: {
                                    ArticlePreviewCardView(article: article)
                                        .padding(.horizontal, 8)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    } else if let errorMessage = homeVM.errorMessage {
                        Text(errorMessage)
                    }
                }
                .task {
                    await homeVM.loadArticles()
                }
            }
            .navigationDestination(for: Screen.self) { screen in
                switch screen {
                    
                case .topicsList:
                    SpeakingTopicsView()
                        .environmentObject(homeCoordinator)
                    
                case .audioRecording(let topicId):
                    RecordingView(
                        recordingVM: RecordingViewModel(
                            topicId: topicId
                        )
                    )
                    .environmentObject(homeCoordinator)
                    
                case .assesmentResults(let sessionId):
                    SpeakingAssesmentView(
                        assesmentVM: SpeakingAssessmentViewModel(
                            sessionID: sessionId
                        )
                    )
                    .environmentObject(homeCoordinator)
                    
                case .articlesPreview:
                    ArticlesPreviewView()
                        .environmentObject(homeCoordinator)
                    
                case .article(let id):
                    ArticleView(articleVM: ArticleViewModel(articleID: id))
                        .environmentObject(homeCoordinator)
                    
                case .articleAnalisis(let article):
                    ArticleAnalysisView(article: article)
                        .environmentObject(homeCoordinator)

                case .flashCards:
                    FlashCardsMainView()
                        .environmentObject(homeCoordinator)

                case .addNewWord(let groupID):
                    AddNewWordView(groupID: groupID)
                        .environmentObject(homeCoordinator)

                case .addNewWordsGroup:
                    AddNewWordsGroupView()
                        .environmentObject(homeCoordinator)

                case .memoriseWords(let groupID):
                    MemoriseWordsView(groupID: groupID)
                        .environmentObject(homeCoordinator)
                    
                case .flashcardsCollectionScreen(groupID: let groupID):
                    FlashcardsCollectionScreen(groupID: groupID)
                        .environmentObject(homeCoordinator)
                }
            }
        }
    }
    
    private var speachAssesment: some View {
        VStack(spacing: 16) {
            HStack(alignment: .top) {
                VStack(alignment: .leading) {
                    Text("Speech Practice")
                        .font(.headline)
                        .bold()
                    
                    Text ("Practice your speaking skills")
                        .font(.footnote)
                }
                
                Spacer()
                
                Image(systemName: "microphone.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .foregroundStyle(colorPaletteManager.palette.primary)
            }
            
            Button {
                homeCoordinator.push(.topicsList)
            } label: {
                Text("Start speaking")
                    .foregroundStyle(colorPaletteManager.palette.foreground)
                    .padding(12)
                    .frame(maxWidth: .infinity)
                    .background(colorPaletteManager.palette.primary)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
        }
        .padding()
        .background(colorPaletteManager.palette.foreground)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .padding(8)
    }

    private var flashcardsSection: some View {
        Button {
            homeCoordinator.push(.flashCards)
        } label: {
            VStack(spacing: 16) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading) {
                        Text("Flashcards")
                            .font(.headline)
                            .bold()
                            .foregroundStyle(.primary)

                        Text("Review your vocabulary")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Image(systemName: "book.pages.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(colorPaletteManager.palette.primary)
                }

                HStack(spacing: 8) {
                    Text("\(flashCardStorage.getNewCardsCount()) new")
                        .font(.footnote)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(colorPaletteManager.palette.secondary)
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                    Text("\(flashCardStorage.getReviewCardsCount()) to review")
                        .font(.footnote)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(colorPaletteManager.palette.secondary)
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                    Spacer()
                }
            }
            .padding()
            .background(colorPaletteManager.palette.foreground)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(8)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
