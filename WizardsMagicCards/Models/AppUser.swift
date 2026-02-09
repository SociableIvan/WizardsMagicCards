//
//  AppUser.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

import Foundation

struct AppUser: Codable {
    var name: String
    var cardSuitStyle: String
    var birthdayDate: Date
    var gender: Gender
    var job: String
}




enum Gender: String, Codable {
    case male
    case female
}
