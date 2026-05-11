//
//  QuiverPulse.swift
//  SorterMa
//

import UIKit

enum QuiverPulse {

    enum Grade { case tap, nudge, snap, boom, tick }

    private static let lightPurr  = UIImpactFeedbackGenerator(style: .light)
    private static let firmThump  = UIImpactFeedbackGenerator(style: .medium)
    private static let heavyKnock = UIImpactFeedbackGenerator(style: .heavy)
    private static let sprinkle   = UISelectionFeedbackGenerator()
    private static let chorus     = UINotificationFeedbackGenerator()

    static func prime() {
        lightPurr.prepare()
        firmThump.prepare()
        sprinkle.prepare()
    }

    static func stir(_ grade: Grade) {
        guard CairnStore.hapticsOn else { return }
        switch grade {
        case .tap:   sprinkle.selectionChanged()
        case .nudge: lightPurr.impactOccurred()
        case .snap:  firmThump.impactOccurred()
        case .boom:  heavyKnock.impactOccurred()
        case .tick:  sprinkle.selectionChanged()
        }
    }

    static func toll(success: Bool) {
        guard CairnStore.hapticsOn else { return }
        chorus.notificationOccurred(success ? .success : .error)
    }
}
