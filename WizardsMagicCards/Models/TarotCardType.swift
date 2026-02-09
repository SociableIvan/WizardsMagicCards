//
//  TarotCardType.swift
//  WizardsMagicCards
//
//  Created by Ivan Solohub on 05.02.2026.
//

enum TarotCardType: String, CaseIterable, Hashable {
    case magician
    case moon
    case fool
    case highPriestess
    case empress
    case emperor
    case hierophant
    case lovers
    case chariot
    case strength
    case hermit
    case wheelOfFortune
    case justice
    case death
    case temperance
    case star
    
    var card: TarotCard {
        switch self {
            
        case .death:
            return TarotCard(
                cardImage: "cardDeath",
                cardName: "Death",
                infoText: "Transformation, major ending, rebirth, clearing the old."
            )
        case .fool:
            return TarotCard(
                cardImage: "cardFool",
                cardName: "The Fool",
                infoText: "New beginnings, innocence, leap of faith, trusting the journey."
            )
        case .magician:
            return TarotCard(
                cardImage: "cardMagician",
                cardName: "The Magician",
                infoText: "Manifestation, skill, personal power, using your tools to create change."
            )
        case .highPriestess:
            return TarotCard(
                cardImage: "cardHighPriestess",
                cardName: "The High Priestess",
                infoText: "Intuition, hidden knowledge, inner wisdom, mysteries revealed.")
        case .empress:
            return TarotCard(
                cardImage: "cardEmpress",
                cardName: "The Empress",
                infoText: "Abundance, nurturing, growth, beauty, creative energy.")
        case .emperor:
            return TarotCard(
                cardImage: "cardEmperor",
                cardName: "The Emperor",
                infoText: "Authority, structure, control, leadership, solid foundations.")
        case .hierophant:
            return TarotCard(
                cardImage: "cardHierophant",
                cardName: "The Hierophant",
                infoText: "Tradition, spiritual guidance, learning, moral values.")
        case .lovers:
            return TarotCard(
                cardImage: "cardLovers",
                cardName: "The Lovers",
                infoText: "Union, choice, harmony, meaningful connections.")
        case .chariot:
            return TarotCard(
                cardImage: "cardChariot",
                cardName: "The Chariot",
                infoText: "Determination, willpower, victory through focus and discipline.")
        case .strength:
            return TarotCard(
                cardImage: "cardStrength",
                cardName: "Strength",
                infoText: "Inner strength, courage, compassion, calm control.")
        case .hermit:
            return TarotCard(
                cardImage: "cardHermit",
                cardName: "The Hermit",
                infoText: "Solitude, introspection, searching for truth, inner guidance.")
        case .wheelOfFortune:
            return TarotCard(
                cardImage: "cardWheelOfFortune",
                cardName: "Wheel of Fortune",
                infoText: "Change, cycles, destiny, luck turning, unexpected shifts.")
        case .justice:
            return TarotCard(
                cardImage: "cardJustice",
                cardName: "Justice",
                infoText: "Truth, fairness, balance, consequences, ethical decisions.")
        case .temperance:
            return TarotCard(
                cardImage: "cardTemperance",
                cardName: "Temperance",
                infoText: "Balance, harmony, moderation, healing, blending energies.")
        case .moon:
            return TarotCard(
                cardImage: "cardMoon",
                cardName: "The Moon",
                infoText: "Illusion, intuition, dreams, subconscious fears, uncertainty.")
        case .star:
            return TarotCard(
                cardImage: "cardStar",
                cardName: "The Star",
                infoText: "Hope, inspiration, renewal, spiritual clarity.")
        }
    }
}
