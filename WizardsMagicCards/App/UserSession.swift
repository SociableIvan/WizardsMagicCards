//
//  UserSession.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

import Foundation
import Combine
import SwiftUI

final class UserSession: ObservableObject {

    @Published var user: AppUser? {
        didSet { saveToUserDefaults() }
    }
    
    @Published private(set) var favoriteSpreadIDs: Set<String> = [] {
        didSet { saveFavoritesToUserDefaults() }
    }
    
    @Published private(set) var avatarImageData: Data? = nil {
        didSet { saveAvatarToUserDefaults() }
    }
    
    @Published private(set) var dailyCardType: TarotCardType = .magician
    @Published private(set) var dailyAdviceText: String = ""
    
    @Published private(set) var isSmallScreen: Bool = false

    var avatarUIImage: UIImage? {
        guard let avatarImageData else { return nil }
        return UIImage(data: avatarImageData)
    }

    private let storageKey = "wizards_magic_cards.user"
    private let dailyCardTypeKey = "wizards_magic_cards.daily_card.type"
    private let dailyCardDateKey = "wizards_magic_cards.daily_card.date"
    private let dailyAdviceTextKey = "wizards_magic_cards.daily_advice.text"
    private let dailyAdviceDateKey = "wizards_magic_cards.daily_advice.date"
    private let favoritesKey = "wizards_magic_cards.favorites.spreads"
    private let avatarKey = "wizards_magic_cards.avatar.imageData"

    init() {
        user = loadFromUserDefaults()
        loadFavoritesFromUserDefaults()
        loadAvatarFromUserDefaults()
        refreshDailyCardIfNeeded()
        refreshDailyAdviceIfNeeded()
    }
    
    func updateScreenMetricsIfNeeded() {
        let size = UIScreen.main.bounds.size
        let minSide = min(size.width, size.height)
        let maxSide = max(size.width, size.height)

        isSmallScreen = (minSide <= 375 && maxSide <= 667)
    }
    
    func updateAvatar(_ image: UIImage) {
        avatarImageData = image.pngData()
    }

    func removeAvatar() {
        avatarImageData = nil
        UserDefaults.standard.removeObject(forKey: avatarKey)
    }

    private func saveAvatarToUserDefaults() {
        UserDefaults.standard.set(avatarImageData, forKey: avatarKey)
    }

    private func loadAvatarFromUserDefaults() {
        avatarImageData = UserDefaults.standard.data(forKey: avatarKey)
    }
    
    func isFavorite(spreadID: String) -> Bool {
        favoriteSpreadIDs.contains(spreadID)
    }

    func toggleFavorite(spreadID: String) {
        if favoriteSpreadIDs.contains(spreadID) {
            favoriteSpreadIDs.remove(spreadID)
        } else {
            favoriteSpreadIDs.insert(spreadID)
        }
    }

    private func saveFavoritesToUserDefaults() {
        UserDefaults.standard.set(Array(favoriteSpreadIDs), forKey: favoritesKey)
    }

    private func loadFavoritesFromUserDefaults() {
        let arr = UserDefaults.standard.stringArray(forKey: favoritesKey) ?? []
        favoriteSpreadIDs = Set(arr)
    }

    func refreshDailyAdviceIfNeeded(now: Date = .now) {
        let calendar = Calendar.current
        let todayStart = calendar.startOfDay(for: now)

        let defaults = UserDefaults.standard
        let savedDateInterval = defaults.double(forKey: dailyAdviceDateKey)
        let savedDate = savedDateInterval > 0 ? Date(timeIntervalSince1970: savedDateInterval) : nil

        if
            let savedDate,
            calendar.isDate(savedDate, inSameDayAs: todayStart),
            let savedText = defaults.string(forKey: dailyAdviceTextKey),
            !savedText.isEmpty
        {
            dailyAdviceText = savedText
            return
        }

        let newText = DailyAdviceText.all.randomElement() ?? ""
        dailyAdviceText = newText

        defaults.set(newText, forKey: dailyAdviceTextKey)
        defaults.set(todayStart.timeIntervalSince1970, forKey: dailyAdviceDateKey)
    }
    
    func refreshDailyCardIfNeeded(now: Date = .now) {
        let calendar = Calendar.current
        let todayStart = calendar.startOfDay(for: now)

        let defaults = UserDefaults.standard
        let savedDateInterval = defaults.double(forKey: dailyCardDateKey)
        let savedDate = savedDateInterval > 0 ? Date(timeIntervalSince1970: savedDateInterval) : nil

        if let savedDate, calendar.isDate(savedDate, inSameDayAs: todayStart), let savedRaw = defaults.string(forKey: dailyCardTypeKey), let savedType = TarotCardType(rawValue: savedRaw) {
                dailyCardType = savedType
            return
        }
        
        let newType = TarotCardType.allCases.randomElement() ?? .magician
        dailyCardType = newType

        defaults.set(newType.rawValue, forKey: dailyCardTypeKey)
        defaults.set(todayStart.timeIntervalSince1970, forKey: dailyCardDateKey)
    }

    func updateName(_ name: String) {
        if var u = user {
            u.name = name
            user = u
        } else {
            user = AppUser(
                name: name,
                cardSuitStyle: "",
                birthdayDate: .now,
                gender: .male,
                job: ""
            )
        }
    }

    func updateGender(_ gender: Gender) {
        if var u = user {
            u.gender = gender
            user = u
        } else {
            user = AppUser(
                name: "",
                cardSuitStyle: "",
                birthdayDate: .now,
                gender: gender,
                job: ""
            )
        }
    }

    func updateBirthday(_ date: Date) {
        if var u = user {
            u.birthdayDate = date
            user = u
        } else {
            user = AppUser(
                name: "",
                cardSuitStyle: "",
                birthdayDate: date,
                gender: .male,
                job: ""
            )
        }
    }

    func updateCardSuitStyle(_ style: String) {
        if var u = user {
            u.cardSuitStyle = style
            user = u
        } else {
            user = AppUser(
                name: "",
                cardSuitStyle: style,
                birthdayDate: .now,
                gender: .male,
                job: ""
            )
        }
    }

    func updateJob(_ job: String) {
        if var u = user {
            u.job = job
            user = u
        } else {
            user = AppUser(
                name: "",
                cardSuitStyle: "",
                birthdayDate: .now,
                gender: .male,
                job: job
            )
        }
    }

    func reset() {
        user = nil
        UserDefaults.standard.removeObject(forKey: storageKey)
        UserDefaults.standard.removeObject(forKey: dailyCardTypeKey)
        UserDefaults.standard.removeObject(forKey: dailyCardDateKey)
    }

    private func saveToUserDefaults() {
        guard let user else { return }
        do {
            let data = try JSONEncoder().encode(user)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            
        }
    }

    private func loadFromUserDefaults() -> AppUser? {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return nil }
        return try? JSONDecoder().decode(AppUser.self, from: data)
    }
}
