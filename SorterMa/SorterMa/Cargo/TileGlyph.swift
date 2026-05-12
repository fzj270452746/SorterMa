//
//  TileGlyph.swift
//  SorterMa
//

import Foundation

enum TileFamily: Int, CaseIterable, Codable {
    case character = 0
    case dot       = 1
    case bamboo    = 2

    var lexeme: String {
        switch self {
        case .character: return "Character"
        case .dot:       return "Dots"
        case .bamboo:    return "Bamboo"
        }
    }

    var briefMark: String {
        switch self {
        case .character: return "M"
        case .dot:       return "P"
        case .bamboo:    return "S"
        }
    }

    var kanji: String {
        switch self {
        case .character: return "萬"
        case .dot:       return "筒"
        case .bamboo:    return "索"
        }
    }
}

enum TileFlair: Int, Codable, CaseIterable {
    case mundane = 0
    case golden  = 1
    case frosty  = 2
    case spark   = 3
    case magnet  = 4
    case lockjaw = 5

    var rarity: Double {
        switch self {
        case .mundane: return 1.0
        case .golden:  return 0.018
        case .frosty:  return 0.020
        case .spark:   return 0.014
        case .magnet:  return 0.018
        case .lockjaw: return 0.012
        }
    }
}

struct TileGlyph: Hashable, Codable {
    let stamp: UUID
    let family: TileFamily
    let pip: Int
    let flair: TileFlair

    var assetName: String {
        let base: String
        switch family {
        case .character: base = "st-char-"
        case .dot:       base = "st-dots-"
        case .bamboo:    base = "st-tiao-"
        }
        return base + String(pip)
    }

    var displayLabel: String {
        "\(pip)\(family.briefMark)"
    }

    static func == (lhs: TileGlyph, rhs: TileGlyph) -> Bool {
        lhs.stamp == rhs.stamp
    }
}
