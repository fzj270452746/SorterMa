//
//  MeldVerdict.swift
//  SorterMa
//

import Foundation

enum MeldShape {
    case triple   // three identical
    case run      // 1-2-3 same family
    case kong     // four identical
}

struct MeldVerdict {
    let shape: MeldShape
    let tiles: [TileSprite]
    let score: Int
}
