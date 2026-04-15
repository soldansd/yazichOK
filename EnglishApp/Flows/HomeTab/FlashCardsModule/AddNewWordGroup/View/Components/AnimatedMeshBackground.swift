//
//  AnimatedMeshBackground.swift
//  EnglishApp
//
//  Created by Daniil on 23/11/2025.
//

import SwiftUI

struct AnimatedMeshBackground: View {

    @State private var isActive = false
    
    var body: some View {
        TimelineView(.animation) { context in
            let s = context.date.timeIntervalSince1970
            let v = Float(sin(s)) / 4
            
            MeshGradient(
                width: 3,
                height: 3,
                points: [
                    [0.0, 0.0], [0.5, 0.0], [1.0, 0.0],
                    [0.0, 0.5], [0.5 + v, 0.5 - v], [1.0, 0.3 - v],
                    [0.0, 1.0], [0.7 - v, 1.0], [1.0, 1.0],
                ],
                colors: [
                    .softLavender,                          .paleSkyBlue,   isActive ? .blushPink : .mintGreen,
                    .dustyRose,                             .peachCream,    .babyBlue,
                    isActive ? .peachCream : .lilacMist,    .seafoamPastel, .blushPink
                ]
            )
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) {
                isActive = true
            }
        }
    }
}

#Preview {
    AnimatedMeshBackground()
}
