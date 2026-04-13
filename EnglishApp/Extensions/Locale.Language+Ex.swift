//
//  Locale.Language+Ex.swift
//  EnglishApp
//
//  Created by Daniil on 27/03/2026.
//

import Foundation

extension Locale.Language {
    
    func localizedLanguageName(
        locale: Locale = .autoupdatingCurrent
    ) -> String? {
        locale.localizedString(forIdentifier: minimalIdentifier)
    }
}
