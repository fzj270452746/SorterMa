//
//  TinctureVault.swift
//  SorterMa
//

import UIKit

enum TinctureVault {

    static let voidBlack   = hex(0x0E1030)
    static let abyssIndigo = hex(0x1A1C4A)
    static let duskPlum    = hex(0x36246C)
    static let velvetNight = hex(0x221A46)

    static let peachBloom  = hex(0xFFA26B)
    static let mangoGlow   = hex(0xFFC56B)
    static let hibiscus    = hex(0xFF6E9C)
    static let orchid      = hex(0xB86BFF)
    static let aquaFlare   = hex(0x4FE1E8)
    static let limeZest    = hex(0xB6F36A)
    static let amberFlame  = hex(0xFF8A3D)
    static let cobaltSky   = hex(0x3D6BFF)
    static let emberRose   = hex(0xFF4D7A)

    static let porcelain   = UIColor(white: 1, alpha: 1)
    static let parchment   = hex(0xF5EEDC)
    static let softIvory   = hex(0xFFF7EA)
    static let fogGrey     = UIColor(white: 0.85, alpha: 1)
    static let cinderGrey  = hex(0x3B3D58)

    static let suitChar    = hibiscus
    static let suitDots    = aquaFlare
    static let suitTiao    = limeZest

    static let perilCrimson = hex(0xFF3E6C)
    static let warnAmber    = hex(0xFFB648)
    static let tranquilTeal = hex(0x2BD5C4)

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
        if let f = UIFont(name: heavy ? "AvenirNext-Heavy" : "AvenirNext-Bold", size: size) {
            return f
        }
        return .systemFont(ofSize: size, weight: weight)
    }

    static func body(_ size: CGFloat, medium: Bool = false) -> UIFont {
        if let f = UIFont(name: medium ? "AvenirNext-Medium" : "AvenirNext-Regular", size: size) {
            return f
        }
        return .systemFont(ofSize: size, weight: medium ? .medium : .regular)
    }

    static func digit(_ size: CGFloat) -> UIFont {
        if let f = UIFont(name: "AvenirNext-Heavy", size: size) {
            return f
        }
        return .monospacedDigitSystemFont(ofSize: size, weight: .heavy)
    }
}
