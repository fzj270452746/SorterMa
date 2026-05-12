//
//  KnobsLoftController.swift
//  SorterMa
//

import UIKit

final class KnobsLoftController: UIViewController {

    private let backdrop = SpeckBackdrop()
    private let cardSheet = UIView()
    private let titleScribe = UILabel()
    private let closeStud = CircleStud(glyphName: "xmark",
                                       hues: [TinctureVault.cinderGrey, TinctureVault.cinderGrey])
    private let toggleStack = UIStackView()
    private let footerScribe = UILabel()

    private let sfxToggle = ToggleNub()
    private let hapticToggle = ToggleNub()
    private let musicToggle = ToggleNub()

    private let resetCrest = PressableLozenge(title: "Reset Local Records",
                                              hues: [TinctureVault.emberRose, TinctureVault.perilCrimson])

    override func viewDidLoad() {
        super.viewDidLoad()
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
        view.backgroundColor = TinctureVault.velvetNight.withAlphaComponent(0.45)

        view.addSubview(backdrop)
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        backdrop.alpha = 0.55

        cardSheet.backgroundColor = TinctureVault.softIvory
        cardSheet.layer.cornerRadius = 4
        cardSheet.layer.borderColor = TinctureVault.velvetNight.withAlphaComponent(0.7).cgColor
        cardSheet.layer.borderWidth = 1.2
        cardSheet.layer.shadowColor = UIColor.black.cgColor
        cardSheet.layer.shadowOpacity = 0.3
        cardSheet.layer.shadowRadius = 18
        cardSheet.layer.shadowOffset = .init(width: 0, height: 6)
        cardSheet.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(cardSheet)

        let topBand = UIView()
        topBand.backgroundColor = TinctureVault.cobaltSky
        topBand.translatesAutoresizingMaskIntoConstraints = false
        cardSheet.addSubview(topBand)
        NSLayoutConstraint.activate([
            topBand.topAnchor.constraint(equalTo: cardSheet.topAnchor),
            topBand.leadingAnchor.constraint(equalTo: cardSheet.leadingAnchor),
            topBand.trailingAnchor.constraint(equalTo: cardSheet.trailingAnchor),
            topBand.heightAnchor.constraint(equalToConstant: 8)
        ])

        let pad: CGFloat = HeftRuler.isPad ? 64 : 18
        let widthFill = cardSheet.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -pad * 2)
        widthFill.priority = .defaultHigh
        NSLayoutConstraint.activate([
            cardSheet.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cardSheet.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            cardSheet.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: pad),
            cardSheet.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -pad),
            cardSheet.widthAnchor.constraint(lessThanOrEqualToConstant: 480),
            widthFill
        ])

        titleScribe.text = "Settings"
        titleScribe.font = GlyphScribe.heading(22, heavy: true)
        titleScribe.textColor = TinctureVault.velvetNight

        closeStud.grip = { [weak self] in self?.dismiss(animated: true) }
        closeStud.paint([TinctureVault.cinderGrey, TinctureVault.cinderGrey])

        let header = UIStackView(arrangedSubviews: [titleScribe, UIView(), closeStud])
        header.axis = .horizontal
        header.alignment = .center
        header.translatesAutoresizingMaskIntoConstraints = false
        cardSheet.addSubview(header)

        toggleStack.axis = .vertical
        toggleStack.spacing = 14
        toggleStack.translatesAutoresizingMaskIntoConstraints = false

        sfxToggle.pressed = CairnStore.sfxOn
        hapticToggle.pressed = CairnStore.hapticsOn
        musicToggle.pressed = CairnStore.musicOn

        sfxToggle.grip = { CairnStore.sfxOn = $0 }
        hapticToggle.grip = { CairnStore.hapticsOn = $0 }
        musicToggle.grip = { CairnStore.musicOn = $0 }

        toggleStack.addArrangedSubview(buildKnobLine(label: "Sound Effects", knob: sfxToggle))
        toggleStack.addArrangedSubview(buildKnobLine(label: "Haptics", knob: hapticToggle))
        toggleStack.addArrangedSubview(buildKnobLine(label: "Background Tone", knob: musicToggle))

        let column = UIStackView(arrangedSubviews: [header, divider(), toggleStack, divider(), resetCrest, divider(), footerScribe])
        column.axis = .vertical
        column.spacing = 16
        column.alignment = .fill
        column.translatesAutoresizingMaskIntoConstraints = false
        cardSheet.addSubview(column)

        NSLayoutConstraint.activate([
            column.topAnchor.constraint(equalTo: cardSheet.topAnchor, constant: 30),
            column.leadingAnchor.constraint(equalTo: cardSheet.leadingAnchor, constant: 22),
            column.trailingAnchor.constraint(equalTo: cardSheet.trailingAnchor, constant: -22),
            column.bottomAnchor.constraint(equalTo: cardSheet.bottomAnchor, constant: -22),
            closeStud.widthAnchor.constraint(equalToConstant: 36),
            closeStud.heightAnchor.constraint(equalToConstant: 36),
            resetCrest.heightAnchor.constraint(equalToConstant: 48)
        ])

        resetCrest.grip = { [weak self] in self?.askReset() }

        footerScribe.numberOfLines = 0
        footerScribe.font = GlyphScribe.body(11)
        footerScribe.textColor = TinctureVault.cinderGrey
        footerScribe.text = "Mahjong Sorter v1.0\nMelds and runs are tracked locally for stat tracking only."

        for knob in [sfxToggle, hapticToggle, musicToggle] {
            knob.heightAnchor.constraint(equalToConstant: 28).isActive = true
            knob.widthAnchor.constraint(equalToConstant: 58).isActive = true
        }
    }

    private func buildKnobLine(label: String, knob: ToggleNub) -> UIView {
        let lbl = UILabel()
        lbl.text = label
        lbl.font = GlyphScribe.body(15, medium: true)
        lbl.textColor = TinctureVault.velvetNight
        let row = UIStackView(arrangedSubviews: [lbl, UIView(), knob])
        row.axis = .horizontal
        row.alignment = .center
        return row
    }

    private func divider() -> UIView {
        let d = UIView()
        d.backgroundColor = TinctureVault.fogGrey
        d.heightAnchor.constraint(equalToConstant: 1).isActive = true
        return d
    }

    private func askReset() {
        let dialog = ParchmentDialog(
            header: "Reset Records?",
            lore: "This clears your local high scores and history. This cannot be undone.",
            theme: .peril,
            glyphName: "trash.fill",
            choices: [
                .init(label: "Cancel", hues: [TinctureVault.cinderGrey, TinctureVault.cinderGrey]) { },
                .init(label: "Reset", hues: [TinctureVault.emberRose, TinctureVault.perilCrimson]) {
                    let bag = UserDefaults.standard
                    for mode in BoutMode.allCases {
                        bag.removeObject(forKey: mode.crestKey)
                    }
                    bag.removeObject(forKey: CairnKey.totalMelds)
                    bag.removeObject(forKey: CairnKey.totalRuns)
                    bag.removeObject(forKey: CairnKey.longestChain)
                    bag.removeObject(forKey: CairnKey.chronicle)
                }
            ]
        )
        present(dialog, animated: true)
    }
}
