//
//  BoutMode.swift
//  SorterMa
//

import UIKit

enum BoutMode: String, CaseIterable, Codable {

    case endless
    case sprint
    case order
    case zen

    var headline: String {
        switch self {
        case .endless: return "Endless Run"
        case .sprint:  return "Rapid Sprint"
        case .order:   return "Order Quest"
        case .zen:     return "Tranquil Zen"
        }
    }

    var blurb: String {
        switch self {
        case .endless: return "Survive escalating waves and chase a high tally."
        case .sprint:  return "Tiles pour fast. Stay calm and clear with grit."
        case .order:   return "Fulfil specific meld lists before the timer ends."
        case .zen:     return "No failure. Pure sorting bliss for unwinding."
        }
    }

    var crestKey: String {
        switch self {
        case .endless: return CairnKey.bestInfinite
        case .sprint:  return CairnKey.bestSprint
        case .order:   return CairnKey.bestOrder
        case .zen:     return CairnKey.bestZen
        }
    }

    var emblem: String {
        switch self {
        case .endless: return "infinity.circle.fill"
        case .sprint:  return "bolt.circle.fill"
        case .order:   return "list.bullet.clipboard.fill"
        case .zen:     return "leaf.circle.fill"
        }
    }

    var palette: [UIColor] {
        switch self {
        case .endless:
            return [TinctureVault.orchid, TinctureVault.cobaltSky]
        case .sprint:
            return [TinctureVault.amberFlame, TinctureVault.emberRose]
        case .order:
            return [TinctureVault.aquaFlare, TinctureVault.cobaltSky]
        case .zen:
            return [TinctureVault.limeZest, TinctureVault.aquaFlare]
        }
    }
}

struct WaveTuning {

    let initialCadence: TimeInterval
    let minimumCadence: TimeInterval
    let cadenceDrop:    TimeInterval
    let dropEvery:      TimeInterval
    let stowCards:      Int
    let stageCapacity:  Int
    let countdown:      TimeInterval?
    let allowFailure:   Bool

    static func tuning(for mode: BoutMode) -> WaveTuning {
        switch mode {
        case .endless:
            return .init(initialCadence: 1.6,
                         minimumCadence: 0.42,
                         cadenceDrop: 0.08,
                         dropEvery: 18,
                         stowCards: 6,
                         stageCapacity: 10,
                         countdown: nil,
                         allowFailure: true)
        case .sprint:
            return .init(initialCadence: 0.95,
                         minimumCadence: 0.32,
                         cadenceDrop: 0.07,
                         dropEvery: 14,
                         stowCards: 5,
                         stageCapacity: 10,
                         countdown: 90,
                         allowFailure: true)
        case .order:
            return .init(initialCadence: 1.4,
                         minimumCadence: 0.55,
                         cadenceDrop: 0.05,
                         dropEvery: 22,
                         stowCards: 7,
                         stageCapacity: 10,
                         countdown: 150,
                         allowFailure: true)
        case .zen:
            return .init(initialCadence: 1.9,
                         minimumCadence: 0.95,
                         cadenceDrop: 0.04,
                         dropEvery: 30,
                         stowCards: 8,
                         stageCapacity: 10,
                         countdown: nil,
                         allowFailure: false)
        }
    }
}
