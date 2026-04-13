//
//  TranslationCoordinator.swift
//  EnglishApp
//
//  Created by Daniil on 13/04/2026.
//

import Foundation
import SwiftUI

final class TranslationCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    
    func push(_ screen: TranslationScreen) {
        path.append(screen)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
