//
//  LanguageSheet.swift
//  EnglishApp
//
//  Created by Daniil on 16/04/2026.
//

import Foundation

enum LanguageSheet: String, Identifiable {
    case source
    case target
    
    var id: String {
        rawValue
    }
}
