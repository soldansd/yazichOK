//
//  SegmentedColorCircle.swift
//  EnglishApp
//
//  Created by Daniil on 15/04/2026.
//

import SwiftUI

struct SegmentedColorCircle: View {
    let colors: [Color]

    var body: some View {
        ZStack {
            ForEach(Array(colors.enumerated()), id: \.offset) { idx, color in
                SegmentedCircleShape(colorsCount: colors.count, segmentIndex: idx)
                    .fill(color)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}
