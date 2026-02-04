//
//  App+Font.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 02.02.2026.
//

import SwiftUI

extension Font {
    
    static func jaini(_ weight: JainiWeight, size: CGFloat) -> Font {
        Font.custom(weight.rawValue, size: size)
    }

    enum JainiWeight: String {
        case regular = "Jaini-Regular"
    }
    
    static func abel(_ weight: AbelWeight, size: CGFloat) -> Font {
        Font.custom(weight.rawValue, size: size)
    }

    enum AbelWeight: String {
        case regular = "Abel-Regular"
    }
}

