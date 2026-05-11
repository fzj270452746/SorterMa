//
//  TileBrew.swift
//  SorterMa
//

import Foundation

final class TileBrew {

    private var rng: SystemRandomNumberGenerator
    private let allowFlairs: Bool

    init(allowFlairs: Bool = true) {
        self.rng = SystemRandomNumberGenerator()
        self.allowFlairs = allowFlairs
    }

    func conjure() -> TileGlyph {
        let fams: [TileFamily] = [.character, .dot, .bamboo]
        let fam = fams.randomElement(using: &rng) ?? .character
        let pip = Int.random(in: 1...9, using: &rng)
        let flair = pickFlair()
        return TileGlyph(stamp: UUID(), family: fam, pip: pip, flair: flair)
    }

    private func pickFlair() -> TileFlair {
        guard allowFlairs else { return .mundane }
        let roll = Double.random(in: 0..<1, using: &rng)
        var cursor = 0.0
        for f in TileFlair.allCases where f != .mundane {
            cursor += f.rarity
            if roll < cursor { return f }
        }
        return .mundane
    }

    func conjureCluster(prefer family: TileFamily? = nil, count: Int) -> [TileGlyph] {
        let chosenFamily = family ?? TileFamily.allCases.randomElement(using: &rng) ?? .character
        let pip = Int.random(in: 1...9, using: &rng)
        return (0..<count).map { _ in
            TileGlyph(stamp: UUID(), family: chosenFamily, pip: pip, flair: .mundane)
        }
    }
}
