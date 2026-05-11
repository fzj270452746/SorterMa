//
//  MeldArbiter.swift
//  SorterMa
//

import Foundation

enum MeldArbiter {

    static func detect(in lane: StagingLane) -> [MeldVerdict] {
        var verdicts: [MeldVerdict] = []
        var pool = lane.residents

        // detect kongs first
        var groups: [String: [TileSprite]] = [:]
        for tile in pool {
            let key = "\(tile.glyph.family.rawValue)-\(tile.glyph.pip)"
            groups[key, default: []].append(tile)
        }
        for (_, members) in groups where members.count >= 4 {
            let four = Array(members.prefix(4))
            verdicts.append(.init(shape: .kong, tiles: four, score: 220))
            pool.removeAll { sp in four.contains { $0 === sp } }
        }

        // detect triples (skip golden alone—only triples among matching)
        groups.removeAll()
        for tile in pool {
            let key = "\(tile.glyph.family.rawValue)-\(tile.glyph.pip)"
            groups[key, default: []].append(tile)
        }
        for (_, members) in groups where members.count >= 3 {
            let three = Array(members.prefix(3))
            verdicts.append(.init(shape: .triple, tiles: three, score: 90))
            pool.removeAll { sp in three.contains { $0 === sp } }
        }

        // detect runs (1-2-3 sequence in same family)
        var byFamilyPip: [TileFamily: [Int: TileSprite]] = [:]
        for tile in pool {
            byFamilyPip[tile.glyph.family, default: [:]][tile.glyph.pip] = tile
        }
        for fam in [TileFamily.character, .dot, .bamboo] {
            guard var pool2 = byFamilyPip[fam] else { continue }
            var pip = 1
            while pip <= 7 {
                if let a = pool2[pip], let b = pool2[pip + 1], let c = pool2[pip + 2] {
                    verdicts.append(.init(shape: .run, tiles: [a, b, c], score: 130))
                    pool2.removeValue(forKey: pip)
                    pool2.removeValue(forKey: pip + 1)
                    pool2.removeValue(forKey: pip + 2)
                    pip += 3
                } else {
                    pip += 1
                }
            }
        }

        return verdicts
    }
}
