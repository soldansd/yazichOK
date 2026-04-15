//
//  ListeningProgressBar.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct ListeningProgressBar: View {
    let progress: Double
    let tint: Color
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: ListeningPracticeUI.Radius.bar)
                    .fill(.gray.opacity(ListeningPracticeUI.Opacity.track))
                    .frame(height: ListeningPracticeUI.Size.progressBarHeight)
                
                RoundedRectangle(cornerRadius: ListeningPracticeUI.Radius.bar)
                    .fill(tint)
                    .frame(
                        width: geometry.size.width * min(max(progress, 0), 1),
                        height: ListeningPracticeUI.Size.progressBarHeight
                    )
            }
        }
        .frame(height: ListeningPracticeUI.Size.progressBarHeight)
    }
}
