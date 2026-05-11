//
//  CairnStore.swift
//  SorterMa
//

import Foundation

enum CairnKey {
    static let bestInfinite = "sm.pinnacle.infinite"
    static let bestSprint   = "sm.pinnacle.sprint"
    static let bestOrder    = "sm.pinnacle.order"
    static let bestZen      = "sm.pinnacle.zen"
    static let totalMelds   = "sm.total.melds"
    static let totalRuns    = "sm.total.runs"
    static let longestChain = "sm.longest.chain"
    static let soundOn      = "sm.flag.sfx"
    static let hapticsOn    = "sm.flag.haptic"
    static let musicOn      = "sm.flag.music"
    static let primerSeen   = "sm.flag.primer"
    static let pilgrimName  = "sm.pilgrim.name"
    static let chronicle    = "sm.chronicle"
}

enum CairnStore {

    private static let jar = UserDefaults.standard

    static var sfxOn: Bool {
        get { jar.object(forKey: CairnKey.soundOn) as? Bool ?? true }
        set { jar.set(newValue, forKey: CairnKey.soundOn) }
    }

    static var hapticsOn: Bool {
        get { jar.object(forKey: CairnKey.hapticsOn) as? Bool ?? true }
        set { jar.set(newValue, forKey: CairnKey.hapticsOn) }
    }

    static var musicOn: Bool {
        get { jar.object(forKey: CairnKey.musicOn) as? Bool ?? true }
        set { jar.set(newValue, forKey: CairnKey.musicOn) }
    }

    static var primerSeen: Bool {
        get { jar.bool(forKey: CairnKey.primerSeen) }
        set { jar.set(newValue, forKey: CairnKey.primerSeen) }
    }

    static var pilgrimName: String {
        get { jar.string(forKey: CairnKey.pilgrimName) ?? "Wayfarer" }
        set { jar.set(newValue, forKey: CairnKey.pilgrimName) }
    }

    static var totalMelds: Int {
        get { jar.integer(forKey: CairnKey.totalMelds) }
        set { jar.set(newValue, forKey: CairnKey.totalMelds) }
    }

    static var totalRuns: Int {
        get { jar.integer(forKey: CairnKey.totalRuns) }
        set { jar.set(newValue, forKey: CairnKey.totalRuns) }
    }

    static var longestChain: Int {
        get { jar.integer(forKey: CairnKey.longestChain) }
        set { jar.set(newValue, forKey: CairnKey.longestChain) }
    }

    static func pinnacle(of mode: BoutMode) -> Int {
        jar.integer(forKey: mode.crestKey)
    }

    static func enshrine(_ value: Int, for mode: BoutMode) -> Bool {
        let old = pinnacle(of: mode)
        if value > old {
            jar.set(value, forKey: mode.crestKey)
            return true
        }
        return false
    }

    static func chronicle() -> [ChronicleEntry] {
        guard let data = jar.data(forKey: CairnKey.chronicle),
              let list = try? JSONDecoder().decode([ChronicleEntry].self, from: data) else {
            return []
        }
        return list
    }

    static func etchRun(_ entry: ChronicleEntry) {
        var list = chronicle()
        list.insert(entry, at: 0)
        if list.count > 30 { list = Array(list.prefix(30)) }
        if let data = try? JSONEncoder().encode(list) {
            jar.set(data, forKey: CairnKey.chronicle)
        }
    }
}

struct ChronicleEntry: Codable {
    let modeTag: String
    let score: Int
    let melds: Int
    let peakChain: Int
    let stamp: Date
}
