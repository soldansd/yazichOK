//
//  MainTabView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    @Environment(ColorPaletteManager.self) private var colorPaletteManager

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            LearnView()
                .tabItem {
                    Label("Learn", systemImage: "book.fill")
                }
                .tag(1)
            
            TranslatorView()
                .tabItem {
                    Label("Translate", systemImage: "translate")
                }
                .tag(2)

            ProgressTabView()
                .tabItem {
                    Label("Progress", systemImage: "trophy.fill")
                }
                .tag(3)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(4)
        }
        .tint(colorPaletteManager.palette.primary)
    }
}

#Preview {
    MainTabView()
}
