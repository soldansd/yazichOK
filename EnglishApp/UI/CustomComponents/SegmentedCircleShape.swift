//
//  SegmentedCircleShape.swift
//  EnglishApp
//
//  Created by Daniil on 15/04/2026.
//

import SwiftUI

struct SegmentedCircleShape: Shape {
    let colorsCount: Int
    let segmentIndex: Int

    func path(in rect: CGRect) -> Path {
        guard colorsCount > 0, segmentIndex < colorsCount else { return Path() }

        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        let step = 2 * Double.pi / Double(colorsCount)
        let startOffset = -Double.pi / 2

        let start = startOffset + Double(segmentIndex) * step
        let end = start + step

        var path = Path()
        path.move(to: center)
        path.addArc(
            center: center,
            radius: radius,
            startAngle: .radians(start),
            endAngle: .radians(end),
            clockwise: false
        )
        path.closeSubpath()
        return path
    }
}
