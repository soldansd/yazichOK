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
    
    var currentType: PaletteType

    var palette: ColorPalette { currentType.palette }

    init(_ type: PaletteType) {
        self.currentType = type
    }

    func setTypeWithAnimation(_ type: PaletteType) {
        withAnimation(.bouncy(duration: 1.0)) {
            currentType = type
        }
    }
}
