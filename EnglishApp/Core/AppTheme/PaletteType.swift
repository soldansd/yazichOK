//
//  PaletteType.swift
//  EnglishApp
//
//  Created by Daniil on 15/04/2026.
//

import Foundation
import SwiftUI
import UIKit

enum PaletteType: String, CaseIterable {
    case system = "System"
    case custom = "Custom"
    case sunset = "Sunset"
    case forest = "Forest"
    case lavender = "Lavender"
    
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
                background: Color("appBackground"),
                foreground: Color("appForeground"),
                primary: Color("darkBlue"),
                secondary: Color("pastelBlue")
            )
            
        case .sunset:
            ColorPalette(
                background: Self.dynamicColor(
                    light: UIColor(red: 1.0, green: 0.96, blue: 0.92, alpha: 1.0),
                    dark: UIColor(red: 0.16, green: 0.12, blue: 0.10, alpha: 1.0)
                ),
                foreground: Self.dynamicColor(
                    light: UIColor(red: 1.0, green: 0.99, blue: 0.97, alpha: 1.0),
                    dark: UIColor(red: 0.23, green: 0.17, blue: 0.14, alpha: 1.0)
                ),
                primary: Self.dynamicColor(
                    light: UIColor(red: 0.86, green: 0.37, blue: 0.23, alpha: 1.0),
                    dark: UIColor(red: 1.0, green: 0.58, blue: 0.41, alpha: 1.0)
                ),
                secondary: Self.dynamicColor(
                    light: UIColor(red: 0.98, green: 0.78, blue: 0.60, alpha: 1.0),
                    dark: UIColor(red: 0.46, green: 0.30, blue: 0.22, alpha: 1.0)
                )
            )
            
        case .forest:
            ColorPalette(
                background: Self.dynamicColor(
                    light: UIColor(red: 0.93, green: 0.97, blue: 0.93, alpha: 1.0),
                    dark: UIColor(red: 0.08, green: 0.15, blue: 0.11, alpha: 1.0)
                ),
                foreground: Self.dynamicColor(
                    light: UIColor(red: 0.98, green: 1.0, blue: 0.98, alpha: 1.0),
                    dark: UIColor(red: 0.13, green: 0.22, blue: 0.16, alpha: 1.0)
                ),
                primary: Self.dynamicColor(
                    light: UIColor(red: 0.17, green: 0.46, blue: 0.29, alpha: 1.0),
                    dark: UIColor(red: 0.53, green: 0.83, blue: 0.62, alpha: 1.0)
                ),
                secondary: Self.dynamicColor(
                    light: UIColor(red: 0.71, green: 0.86, blue: 0.73, alpha: 1.0),
                    dark: UIColor(red: 0.24, green: 0.36, blue: 0.28, alpha: 1.0)
                )
            )
            
        case .lavender:
            ColorPalette(
                background: Self.dynamicColor(
                    light: UIColor(red: 0.96, green: 0.94, blue: 0.99, alpha: 1.0),
                    dark: UIColor(red: 0.12, green: 0.11, blue: 0.20, alpha: 1.0)
                ),
                foreground: Self.dynamicColor(
                    light: UIColor(red: 1.0, green: 0.98, blue: 1.0, alpha: 1.0),
                    dark: UIColor(red: 0.20, green: 0.18, blue: 0.30, alpha: 1.0)
                ),
                primary: Self.dynamicColor(
                    light: UIColor(red: 0.43, green: 0.35, blue: 0.78, alpha: 1.0),
                    dark: UIColor(red: 0.72, green: 0.63, blue: 1.0, alpha: 1.0)
                ),
                secondary: Self.dynamicColor(
                    light: UIColor(red: 0.81, green: 0.76, blue: 0.95, alpha: 1.0),
                    dark: UIColor(red: 0.34, green: 0.30, blue: 0.49, alpha: 1.0)
                )
            )
        }
    }
    
    private static func dynamicColor(light: UIColor, dark: UIColor) -> Color {
        Color(UIColor { traits in
            traits.userInterfaceStyle == .dark ? dark : light
        })
    }
}
