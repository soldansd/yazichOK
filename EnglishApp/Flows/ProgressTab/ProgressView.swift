//
//  ProgressView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct ProgressTabView: View {
    @Environment(ColorPaletteManager.self) private var colorPaletteManager
    
    var body: some View {
        NavigationStack {
            ZStack {
                Rectangle()
                    .fill(colorPaletteManager.palette.background)
                    .ignoresSafeArea()

                VStack {
                    Image(systemName: "trophy.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .foregroundStyle(colorPaletteManager.palette.primary)
                        .padding()

                    Text("Progress")
                        .font(.largeTitle)
                        .bold()
                        .padding(.bottom, 8)

                    Text("Track your learning journey")
                        .foregroundStyle(.secondary)
                        .padding(.bottom, 32)

                    Text("Coming soon")
                        .font(.headline)
                        .foregroundStyle(colorPaletteManager.palette.primary)
                        .padding()
                        .background(colorPaletteManager.palette.secondary)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    ProgressTabView()
}
