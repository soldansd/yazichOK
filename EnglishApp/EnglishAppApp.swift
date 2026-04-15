//
//  EnglishAppApp.swift
//  EnglishApp
//
//  Created by Даниил Соловьев on 28/03/2025.
//

import SwiftUI

@main
struct EnglishAppApp: App {
    @StateObject private var authManager = MockAuthManager.shared
    @State private var colorPaletteManager = ColorPaletteManager(.system)

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(colorPaletteManager)
//            if authManager.isAuthenticated {
//                MainTabView()
//            } else {
//                SignInView()
//            }
        }
    }
}
