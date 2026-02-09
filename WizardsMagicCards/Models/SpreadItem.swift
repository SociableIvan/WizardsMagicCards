//
//  SpreadItem.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 09.02.2026.
//

import Foundation

struct SpreadItem: Identifiable, Hashable {
    let title: String
    let layout: SpreadLayout

    var id: String { "\(layout.id)|\(title)" }
}
