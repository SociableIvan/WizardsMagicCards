//
//  MaterialStatus.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

import Foundation

enum MaterialStatus: Int, CaseIterable {
    case free
    case crush
    case complicated
    case relationship
    case engaged
    case married
    case divorced
    case widowed

    var title: String {
        switch self {
        case .free: return "Free"
        case .crush: return "I have a crush"
        case .complicated: return "it's Complicated"
        case .relationship: return "In a relationship"
        case .engaged: return "Engaged"
        case .married: return "Married"
        case .divorced: return "Divorced"
        case .widowed: return "Widowed"
        }
    }
}
