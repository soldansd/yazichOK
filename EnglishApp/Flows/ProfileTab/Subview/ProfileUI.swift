//
//  ProfileUI.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

enum ProfileUI {
    enum Spacing {
        static let xSmall: CGFloat = 8
        static let small: CGFloat = 12
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let topInset: CGFloat = 32
    }
    
    enum Size {
        static let avatar: CGFloat = 100
        static let icon: CGFloat = 24
        static let palettePreview: CGFloat = 18
    }
    
    enum Radius {
        static let card: CGFloat = 12
    }
    
    enum Layout {
        static let dividerLeadingInset: CGFloat = 60
    }
    
    enum Text {
        static let manageAccount = "Manage your account and settings"
        static let appColorPalette = "App color palette"
        static let accountSettings = "Account Settings"
        static let notifications = "Notifications"
        static let privacy = "Privacy"
        static let helpSupport = "Help & Support"
        static let signOut = "Sign Out"
    }
    
    enum Symbol {
        static let avatar = "person.circle.fill"
        static let swatchPalette = "swatchpalette.fill"
        static let account = "person.fill"
        static let notifications = "bell.fill"
        static let privacy = "lock.fill"
        static let help = "questionmark.circle.fill"
        static let chevronRight = "chevron.right"
    }
}
