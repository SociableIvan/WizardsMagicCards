//
//  TrainingCategory.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import Foundation

enum TrainingCategory: CaseIterable, Hashable {
    case majorArcana
    case suitOfCups
    case suitOfPentacles
    case suitOfWands
    case suitOfSwords

    var title: String {
        switch self {
        case .majorArcana: return "Major Arcana"
        case .suitOfCups: return "Suit of Cups"
        case .suitOfPentacles: return "Suit of Pentacles"
        case .suitOfWands: return "Suit of Wands"
        case .suitOfSwords: return "Suit of Swords"
        }
    }

    var info: String {
        switch self {
        case .majorArcana:
            return "Represents life-changing events, spiritual lessons, destiny, deep transformation, and the major themes shaping a person’s journey."
        case .suitOfCups:
            return "Symbolizes emotions, relationships, intuition, love, creativity, and the flow of the heart."
        case .suitOfPentacles:
            return "Represents material world, work, finances, stability, health, and long-term growth."
        case .suitOfWands:
            return "Symbolizes passion, energy, ambition, action, inspiration, and personal drive."
        case .suitOfSwords:
            return "Represents thoughts, communication, decisions, conflict, clarity, and truth."
        }
    }
}
