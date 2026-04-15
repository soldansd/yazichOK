//
//  ProfileThemePickerRow.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct ProfileThemePickerRow: View {
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    
    var body: some View {
        Picker(selection: Binding(
            get: { colorPaletteManager.currentType },
            set: { colorPaletteManager.setTypeWithAnimation($0) }
        )) {
            ForEach(PaletteType.allCases, id: \.self) { type in
                Label {
                    Text(type.rawValue)
                } icon: {
                    SegmentedColorCircle(colors: [type.palette.secondary, type.palette.primary])
                        .frame(width: ProfileUI.Size.palettePreview, height: ProfileUI.Size.palettePreview)
                }
                .tag(type)
            }
        } label: {
            ProfileSettingRow(
                icon: ProfileUI.Symbol.swatchPalette,
                title: ProfileUI.Text.appColorPalette,
                showChevron: false
            )
        }
        .tint(.primary)
        .pickerStyle(.navigationLink)
        .padding(.trailing)
    }
}
