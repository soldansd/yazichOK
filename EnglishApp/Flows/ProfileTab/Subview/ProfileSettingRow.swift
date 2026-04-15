//
//  ProfileSettingRow.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct ProfileSettingRow: View {
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    let icon: String
    let title: String
    let showChevron: Bool
    
    init(icon: String, title: String, showChevron: Bool = true) {
        self.icon = icon
        self.title = title
        self.showChevron = showChevron
    }
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(colorPaletteManager.palette.primary)
                .frame(width: ProfileUI.Size.icon)
                .padding(.leading)
            
            Text(title)
                .foregroundStyle(.primary)
                .padding(.vertical, ProfileUI.Spacing.medium)
            
            Spacer()
            
            if showChevron {
                Image(systemName: ProfileUI.Symbol.chevronRight)
                    .foregroundStyle(.secondary)
                    .font(.caption)
            }
        }
        .padding(.trailing)
    }
}
