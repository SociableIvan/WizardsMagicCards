//
//  TarotCard.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//
import Foundation

struct TarotCard: Identifiable, Hashable {
    let id = UUID()
    let cardImage: String
    let cardName: String
    let infoText: String
}
