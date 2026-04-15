//
//  GrammarTestProgressBar.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct GrammarTestProgressBar: View {
    let progress: Double
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                Rectangle()
                    .fill(.gray.opacity(GrammarTestUI.Opacity.progressTrack))
                    .frame(height: GrammarTestUI.Size.progressBarHeight)
                
                Rectangle()
                    .fill(.green)
                    .frame(
                        width: geometry.size.width * min(max(progress, 0), 1),
                        height: GrammarTestUI.Size.progressBarHeight
                    )
            }
        }
        .frame(height: GrammarTestUI.Size.progressBarHeight)
    }
}
