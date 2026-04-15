//
//  TranscriptionErrorBanner.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import SwiftUI

struct TranscriptionErrorBanner: View {
    let text: String
    
    var body: some View {
        Text(text)
            .font(.footnote)
            .foregroundStyle(.red)
    }
}
