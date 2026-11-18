//
//  TarotCard.swift
//  TarotGo
//
//  Created by Sebastian Strus on 4/12/26.
//

import Foundation

/// The 22 arcana are the building blocks of the Destiny Matrix.
enum TarotSuit: String, Codable {
    case majorArcana = "Major Arcana"

    var localizedName: String {
        let key = "suit.\(rawValue.lowercased().replacingOccurrences(of: " ", with: "_"))"
        return NSLocalizedString(key, comment: "Arcana group name")
    }
}

struct TarotCard: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let suit: TarotSuit
    let arcanaNumber: Int?
    let keywords: [String]

    var imageName: String {
        id
    }

    var localizedName: String {
        let key = "card.\(id)"
        return NSLocalizedString(key, comment: "Arcana name")
    }

    var localizedKeywords: [String] {
        keywords.map { keyword in
            let key = "keyword.\(keyword.lowercased().replacingOccurrences(of: " ", with: "_").replacingOccurrences(of: "-", with: "_"))"
            return NSLocalizedString(key, comment: "")
        }
    }
}
