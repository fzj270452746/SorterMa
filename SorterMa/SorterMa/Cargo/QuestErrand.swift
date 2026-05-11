//
//  QuestErrand.swift
//  SorterMa
//

import Foundation

enum QuestKind: String, Codable {
    case triple   // 3 same tiles
    case run      // sequence of 3 in same family
    case quad     // 4 same tiles (kong)
}

struct QuestErrand: Codable {
    let kind: QuestKind
    let family: TileFamily?
    var goal: Int
    var done: Int

    var isFinished: Bool { done >= goal }

    var phrasing: String {
        switch kind {
        case .triple: return "Build \(goal) Triplets"
        case .run:    return "Forge \(goal) Runs"
        case .quad:   return "Land \(goal) Kongs"
        }
    }
}

enum QuestForge {

    static func brewBatch() -> [QuestErrand] {
        [
            .init(kind: .triple, family: nil, goal: 4, done: 0),
            .init(kind: .run,    family: nil, goal: 3, done: 0),
            .init(kind: .quad,   family: nil, goal: 1, done: 0)
        ]
    }
}
