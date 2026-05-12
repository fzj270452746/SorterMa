//
//  WaveLedger.swift
//  SorterMa
//

import Foundation

final class WaveLedger {

    private(set) var score: Int = 0
    private(set) var meldCount: Int = 0
    private(set) var streak: Int = 0
    private(set) var streakPeak: Int = 0
    private(set) var triples: Int = 0
    private(set) var runs: Int = 0
    private(set) var kongs: Int = 0
    private(set) var elapsed: TimeInterval = 0

    private(set) var quests: [QuestErrand] = []

    func reset(quests: [QuestErrand]) {
        score = 0
        meldCount = 0
        streak = 0
        streakPeak = 0
        triples = 0
        runs = 0
        kongs = 0
        elapsed = 0
        self.quests = quests
    }

    func tick(_ dt: TimeInterval) { elapsed += dt }

    func registerVerdict(_ verdict: MeldVerdict, comboScale: Double) {
        meldCount += 1
        streak += 1
        streakPeak = max(streakPeak, streak)
        switch verdict.shape {
        case .triple: triples += 1
        case .run:    runs += 1
        case .kong:   kongs += 1
        }
        let bonus = Double(verdict.score) * comboScale
        score += Int(bonus)
        bumpQuests(for: verdict)
    }

    func resetStreak() { streak = 0 }

    func bestow(bonus: Int) {
        score += max(0, bonus)
    }

    private func bumpQuests(for verdict: MeldVerdict) {
        for i in 0..<quests.count {
            switch (quests[i].kind, verdict.shape) {
            case (.triple, .triple): quests[i].done += 1
            case (.run, .run):       quests[i].done += 1
            case (.quad, .kong):     quests[i].done += 1
            default: break
            }
        }
    }

    var allQuestsDone: Bool {
        !quests.isEmpty && quests.allSatisfy { $0.isFinished }
    }
}
