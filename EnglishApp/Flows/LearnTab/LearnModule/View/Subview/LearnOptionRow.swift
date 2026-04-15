//
//  LearnOptionRow.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct LearnOptionRow: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.body)
                    .foregroundStyle(.primary)
                
                Spacer()
                
                Image(systemName: LearnUI.Symbol.chevron)
                    .foregroundStyle(.secondary)
                    .font(.caption)
            }
            .padding()
            .background(.white)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
