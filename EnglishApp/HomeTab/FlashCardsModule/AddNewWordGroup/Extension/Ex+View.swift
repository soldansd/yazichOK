//
//  Ex+View.swift
//  EnglishApp
//
//  Created by Daniil on 23/11/2025.
//

import SwiftUI

extension View {
    public func gradientForeground(colors: [Color]) -> some View {
        self
            .overlay(
                LinearGradient(
                    colors: colors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing)
            )
            .mask(self)
    }
}
