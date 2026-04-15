//
//  ColorPaletteManager.swift
//  EnglishApp
//
//  Created by Daniil on 15/04/2026.
//

import Foundation
import SwiftUI

@Observable
final class ColorPaletteManager {
    
    var palette: ColorPalette
        
    init(_ type: PaletteType) {
        palette = type.palette
    }
    
    func setPaletteWithAnimation(_ palette: ColorPalette) {
        withAnimation(.bouncy(duration: 1.0)) {
            self.palette = palette
        }
    }
}
