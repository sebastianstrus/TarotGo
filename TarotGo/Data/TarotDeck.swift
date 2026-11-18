//
//  TarotDeck.swift
//  TarotGo
//
//  Created by Sebastian Strus on 4/12/26.
//

import Foundation

/// The 22 arcana used by the Destiny Matrix positions.
struct TarotDeck {
    static let majorArcana: [TarotCard] = [
        TarotCard(
            id: "the_fool",
            name: "The Fool",
            suit: .majorArcana,
            arcanaNumber: 0,
            keywords: ["New beginnings", "Innocence", "Adventure", "Freedom"]
        ),
        TarotCard(
            id: "the_magician",
            name: "The Magician",
            suit: .majorArcana,
            arcanaNumber: 1,
            keywords: ["Manifestation", "Power", "Skill", "Resourcefulness"]
        ),
        TarotCard(
            id: "the_high_priestess",
            name: "The High Priestess",
            suit: .majorArcana,
            arcanaNumber: 2,
            keywords: ["Intuition", "Mystery", "Inner wisdom", "Divine feminine"]
        ),
        TarotCard(
            id: "the_empress",
            name: "The Empress",
            suit: .majorArcana,
            arcanaNumber: 3,
            keywords: ["Abundance", "Nurturing", "Fertility", "Nature"]
        ),
        TarotCard(
            id: "the_emperor",
            name: "The Emperor",
            suit: .majorArcana,
            arcanaNumber: 4,
            keywords: ["Authority", "Structure", "Control", "Leadership"]
        ),
        TarotCard(
            id: "the_hierophant",
            name: "The Hierophant",
            suit: .majorArcana,
            arcanaNumber: 5,
            keywords: ["Tradition", "Conformity", "Education", "Beliefs"]
        ),
        TarotCard(
            id: "the_lovers",
            name: "The Lovers",
            suit: .majorArcana,
            arcanaNumber: 6,
            keywords: ["Love", "Harmony", "Partnerships", "Choices"]
        ),
        TarotCard(
            id: "the_chariot",
            name: "The Chariot",
            suit: .majorArcana,
            arcanaNumber: 7,
            keywords: ["Willpower", "Determination", "Success", "Control"]
        ),
        TarotCard(
            id: "strength",
            name: "Strength",
            suit: .majorArcana,
            arcanaNumber: 8,
            keywords: ["Courage", "Inner strength", "Compassion", "Confidence"]
        ),
        TarotCard(
            id: "the_hermit",
            name: "The Hermit",
            suit: .majorArcana,
            arcanaNumber: 9,
            keywords: ["Introspection", "Soul searching", "Guidance", "Solitude"]
        ),
        TarotCard(
            id: "wheel_of_fortune",
            name: "Wheel of Fortune",
            suit: .majorArcana,
            arcanaNumber: 10,
            keywords: ["Destiny", "Change", "Cycles", "Good fortune"]
        ),
        TarotCard(
            id: "justice",
            name: "Justice",
            suit: .majorArcana,
            arcanaNumber: 11,
            keywords: ["Fairness", "Truth", "Law", "Accountability"]
        ),
        TarotCard(
            id: "the_hanged_man",
            name: "The Hanged Man",
            suit: .majorArcana,
            arcanaNumber: 12,
            keywords: ["Surrender", "New perspective", "Pause", "Letting go"]
        ),
        TarotCard(
            id: "death",
            name: "Death",
            suit: .majorArcana,
            arcanaNumber: 13,
            keywords: ["Transformation", "Endings", "Change", "Transition"]
        ),
        TarotCard(
            id: "temperance",
            name: "Temperance",
            suit: .majorArcana,
            arcanaNumber: 14,
            keywords: ["Balance", "Moderation", "Patience", "Harmony"]
        ),
        TarotCard(
            id: "the_devil",
            name: "The Devil",
            suit: .majorArcana,
            arcanaNumber: 15,
            keywords: ["Bondage", "Materialism", "Addiction", "Restriction"]
        ),
        TarotCard(
            id: "the_tower",
            name: "The Tower",
            suit: .majorArcana,
            arcanaNumber: 16,
            keywords: ["Upheaval", "Sudden change", "Revelation", "Chaos"]
        ),
        TarotCard(
            id: "the_star",
            name: "The Star",
            suit: .majorArcana,
            arcanaNumber: 17,
            keywords: ["Hope", "Inspiration", "Renewal", "Serenity"]
        ),
        TarotCard(
            id: "the_moon",
            name: "The Moon",
            suit: .majorArcana,
            arcanaNumber: 18,
            keywords: ["Illusion", "Intuition", "Anxiety", "The subconscious"]
        ),
        TarotCard(
            id: "the_sun",
            name: "The Sun",
            suit: .majorArcana,
            arcanaNumber: 19,
            keywords: ["Success", "Joy", "Vitality", "Positivity"]
        ),
        TarotCard(
            id: "judgement",
            name: "Judgement",
            suit: .majorArcana,
            arcanaNumber: 20,
            keywords: ["Reflection", "Reckoning", "Awakening", "Rebirth"]
        ),
        TarotCard(
            id: "the_world",
            name: "The World",
            suit: .majorArcana,
            arcanaNumber: 21,
            keywords: ["Completion", "Achievement", "Fulfillment", "Travel"]
        )
    ]
}
