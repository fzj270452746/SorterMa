//
//  AssetCatalog.swift
//  SorterMa
//

import UIKit

enum AssetCatalog {

    static let allTileNames: [String] = {
        var list: [String] = []
        for prefix in ["ist-char-", "ist-dots-", "ist-tiao-"] {
            for i in 1...9 {
                list.append("\(prefix)\(i)")
            }
        }
        return list
    }()

    static func tileImage(for glyph: TileGlyph) -> UIImage? {
        UIImage(named: glyph.assetName)
    }
}
