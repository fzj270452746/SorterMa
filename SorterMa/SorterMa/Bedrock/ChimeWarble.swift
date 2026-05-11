//
//  ChimeWarble.swift
//  SorterMa
//

import AudioToolbox
import UIKit

enum ChimeWarble {

    private static let drop:   SystemSoundID = 1104
    private static let snap:   SystemSoundID = 1103
    private static let cascade:SystemSoundID = 1025
    private static let peril:  SystemSoundID = 1073
    private static let triumph:SystemSoundID = 1332
    private static let pop:    SystemSoundID = 1306

    enum Cue { case drop, snap, cascade, peril, triumph, pop }

    static func ring(_ cue: Cue) {
        guard CairnStore.sfxOn else { return }
        switch cue {
        case .drop:    AudioServicesPlaySystemSound(drop)
        case .snap:    AudioServicesPlaySystemSound(snap)
        case .cascade: AudioServicesPlaySystemSound(cascade)
        case .peril:   AudioServicesPlaySystemSound(peril)
        case .triumph: AudioServicesPlaySystemSound(triumph)
        case .pop:     AudioServicesPlaySystemSound(pop)
        }
    }
}
