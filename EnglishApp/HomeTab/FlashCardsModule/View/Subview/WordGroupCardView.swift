//
//  WordGroupCardView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct WordGroupCardView: View {
    let group: WordGroup

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .offset(x: -20, y: 12)
                .rotationEffect(.degrees(-6))
                .shadow(radius: 2)
            
            // Back shadow card layer
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .offset(x: -10, y: 6)
                .rotationEffect(.degrees(-4))
                .shadow(radius: 2)

            // Front card layer with main content
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .shadow(radius: 2)

            VStack(spacing: 8) {
                AsyncImage(url: URL(string: group.imageUrl)) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(width: 100, height: 100)
                            .padding(.top, 10)
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 100, height: 100)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .padding(.top, 10)
                    case .failure:
                        Image(systemName: "folder.fill")
                            .font(.system(size: 34, weight: .medium))
                            .foregroundStyle(.gray)
                            .frame(width: 100, height: 100)
                            .background(
                                Circle()
                                    .fill(Color.secondary.opacity(0.15))
                            )
                            .padding(.top, 10)
                    @unknown default:
                        EmptyView()
                    }
                }
                Text(group.name)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .bold()
                    .multilineTextAlignment(.center)
                Text("\(group.totalWords) words")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(4)
            .padding(.bottom, 4)
        }
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    WordGroupCardView(
        group: WordGroup(
            id: UUID(),
            name: "Travel",
            createdAt: "2025-11-15T00:00:00Z",
            currentStreakDays: 5,
            imageUrl: "https://example.com/image.png",
            learnedWords: 8,
            totalWords: 15
        )
    )
    .padding()
}
