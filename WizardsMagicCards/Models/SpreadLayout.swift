//
//  SpreadLayout.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//
import Foundation

enum SpreadLayout: CaseIterable, Identifiable {
    case crossed
    case balanced
    case linear
    case fiveCardCrosseds
    case sevenCardSpreads
    case nineCardSpreads
    case dreamMessages
    case dreamMirror
    case newYear

    var id: String { "\(self)" }
}
