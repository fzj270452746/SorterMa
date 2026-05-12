//
//  TinctureVault.swift
//  SorterMa
//

import UIKit

enum TinctureVault {

    static let voidBlack   = hex(0xF3ECDA)
    static let abyssIndigo = hex(0xE9DEC1)
    static let duskPlum    = hex(0xDDD0AC)
    static let velvetNight = hex(0x2A2418)

    static let peachBloom  = hex(0xE07A5F)
    static let mangoGlow   = hex(0xE3B23C)
    static let hibiscus    = hex(0xC23B22)
    static let orchid      = hex(0x6D4C8E)
    static let aquaFlare   = hex(0x4B7F8E)
    static let limeZest    = hex(0x5D7E4B)
    static let amberFlame  = hex(0xCF7A35)
    static let cobaltSky   = hex(0x2C4870)
    static let emberRose   = hex(0xB13A4C)

    static let porcelain   = UIColor(white: 1, alpha: 1)
    static let parchment   = hex(0xFAF3E0)
    static let softIvory   = hex(0xFFF8EB)
    static let fogGrey     = hex(0xC4B89A)
    static let cinderGrey  = hex(0x6B5E47)

    static let suitChar    = hex(0xB13A4C)
    static let suitDots    = hex(0x2C4870)
    static let suitTiao    = hex(0x5D7E4B)

    static let perilCrimson = hex(0xA02828)
    static let warnAmber    = hex(0xCF7A35)
    static let tranquilTeal = hex(0x4B7F8E)

    static func hex(_ v: Int, alpha: CGFloat = 1) -> UIColor {
        let r = CGFloat((v >> 16) & 0xFF) / 255
        let g = CGFloat((v >> 8) & 0xFF) / 255
        let b = CGFloat(v & 0xFF) / 255
        return UIColor(red: r, green: g, blue: b, alpha: alpha)
    }
}

enum GlyphScribe {

    static func heading(_ size: CGFloat, heavy: Bool = true) -> UIFont {
        let weight: UIFont.Weight = heavy ? .heavy : .bold
        if let f = UIFont(name: heavy ? "Georgia-Bold" : "Georgia", size: size) {
            return f
        }
        return .systemFont(ofSize: size, weight: weight)
    }

    static func body(_ size: CGFloat, medium: Bool = false) -> UIFont {
        if let f = UIFont(name: medium ? "Georgia" : "Georgia", size: size) {
            return f
        }
        return .systemFont(ofSize: size, weight: medium ? .medium : .regular)
    }

    static func digit(_ size: CGFloat) -> UIFont {
        if let f = UIFont(name: "Courier-Bold", size: size) {
            return f
        }
        return .monospacedDigitSystemFont(ofSize: size, weight: .heavy)
    }
}
