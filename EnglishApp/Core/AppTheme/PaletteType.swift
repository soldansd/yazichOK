//
//  PaletteType.swift
//  EnglishApp
//
//  Created by Daniil on 15/04/2026.
//

import Foundation
import SwiftUI

enum PaletteType: String, CaseIterable {
    case system = "System"
    case custom = "Custom"
    
    var palette: ColorPalette {
        switch self {
        case .system:
            ColorPalette(
                background: Color(uiColor: .systemGroupedBackground),
                foreground: Color(uiColor: .secondarySystemGroupedBackground),
                primary: .blue,
                secondary: .blue.opacity(0.8)
            )
            
        case .custom:
            ColorPalette(
                background: .appBackground,
                foreground: .appForeground,
                primary: .darkBlue,
                secondary: .pastelBlue
            )
        }
    }
}
