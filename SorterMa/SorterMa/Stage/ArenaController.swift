//
//  ArenaController.swift
//  SorterMa
//

import SpriteKit
import UIKit

final class ArenaController: UIViewController {

    var mode: BoutMode = .endless

    private let backdrop = SpeckBackdrop()
    private let topRibbon = UIView()
    private let pressureMeter = TallyMeter()
    private let pressureLabel = UILabel()
    private let timerLabel = UILabel()
    private let pauseStud = CircleStud(glyphName: "pause.fill",
                                       hues: [TinctureVault.duskPlum, TinctureVault.orchid])
    private let homeStud = CircleStud(glyphName: "house.fill",
                                      hues: [TinctureVault.cobaltSky, TinctureVault.aquaFlare])
    private let sideRail = UIView()
    private let scorePlate = ChipMedallion(emblem: "star.fill", caption: "SCORE")
    private let comboPlate = ChipMedallion(emblem: "flame.fill", caption: "COMBO")
    private let timerPlate = ChipMedallion(emblem: "stopwatch.fill", caption: "TIME")
    private let sealPanel = SealPagePanel(slotCount: 5)
    private let modeBadge = UILabel()
    private let arenaHost = SKView()
    private let arenaFrame = UIView()
    private let powerWheel = UIView()
    private let powerRail = UIStackView()
    private var frostBtn: PowerStud?
    private var purgeBtn: PowerStud?
    private var tidyBtn: PowerStud?
    private let questHerald = UIView()
    private let questScroll = UILabel()
    private let comboPopper = UILabel()

    private let stage = BoutStage(size: .zero)
    private var stageStarted = false
    private var quitting = false

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = TinctureVault.parchment
        layoutBackdrop()
        layoutTopRibbon()
        layoutSideRail()
        layoutPower()
        layoutArena()
        layoutQuests()
        stage.observer = self
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        kickoff()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let bounds = arenaHost.bounds
        guard bounds.width > 0, bounds.height > 0 else { return }
        if stage.size != bounds.size {
            stage.size = bounds.size
            stage.scaleMode = .resizeFill
            if arenaHost.scene !== stage {
                arenaHost.presentScene(stage)
            }
            stage.relayoutForResize()
        }
    }

    override var prefersStatusBarHidden: Bool { true }

    private func layoutBackdrop() {
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdrop)
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func layoutTopRibbon() {
        topRibbon.backgroundColor = TinctureVault.softIvory
        topRibbon.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.5).cgColor
        topRibbon.layer.borderWidth = 1
        topRibbon.layer.cornerRadius = 4
        topRibbon.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(topRibbon)

        homeStud.grip = { [weak self] in self?.askExit() }
        pauseStud.grip = { [weak self] in self?.togglePause() }

        topRibbon.addSubview(homeStud)
        topRibbon.addSubview(pauseStud)
        homeStud.translatesAutoresizingMaskIntoConstraints = false
        pauseStud.translatesAutoresizingMaskIntoConstraints = false

        modeBadge.text = " \(mode.kanji)  \(mode.headline.uppercased()) "
        modeBadge.textColor = .white
        modeBadge.backgroundColor = mode.palette.first ?? TinctureVault.hibiscus
        modeBadge.font = GlyphScribe.heading(12, heavy: true)
        modeBadge.layer.cornerRadius = 3
        modeBadge.clipsToBounds = true
        modeBadge.textAlignment = .center
        modeBadge.translatesAutoresizingMaskIntoConstraints = false
        topRibbon.addSubview(modeBadge)

        timerLabel.text = "--:--"
        timerLabel.textColor = TinctureVault.velvetNight
        timerLabel.font = GlyphScribe.digit(20)
        timerLabel.textAlignment = .center
        timerLabel.translatesAutoresizingMaskIntoConstraints = false
        topRibbon.addSubview(timerLabel)
        timerLabel.isHidden = mode == .endless || mode == .zen

        pressureLabel.text = "PRESSURE"
        pressureLabel.textColor = TinctureVault.cinderGrey
        pressureLabel.font = GlyphScribe.body(10, medium: true)
        pressureLabel.translatesAutoresizingMaskIntoConstraints = false
        topRibbon.addSubview(pressureLabel)

        pressureMeter.translatesAutoresizingMaskIntoConstraints = false
        topRibbon.addSubview(pressureMeter)

        NSLayoutConstraint.activate([
            topRibbon.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            topRibbon.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            topRibbon.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            topRibbon.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(64)),

            homeStud.leadingAnchor.constraint(equalTo: topRibbon.leadingAnchor, constant: 8),
            homeStud.centerYAnchor.constraint(equalTo: topRibbon.centerYAnchor),
            homeStud.widthAnchor.constraint(equalToConstant: 40),
            homeStud.heightAnchor.constraint(equalToConstant: 40),

            pauseStud.trailingAnchor.constraint(equalTo: topRibbon.trailingAnchor, constant: -8),
            pauseStud.centerYAnchor.constraint(equalTo: topRibbon.centerYAnchor),
            pauseStud.widthAnchor.constraint(equalToConstant: 40),
            pauseStud.heightAnchor.constraint(equalToConstant: 40),

            modeBadge.leadingAnchor.constraint(equalTo: homeStud.trailingAnchor, constant: 12),
            modeBadge.topAnchor.constraint(equalTo: topRibbon.topAnchor, constant: 8),
            modeBadge.heightAnchor.constraint(equalToConstant: 22),

            timerLabel.trailingAnchor.constraint(equalTo: pauseStud.leadingAnchor, constant: -12),
            timerLabel.centerYAnchor.constraint(equalTo: modeBadge.centerYAnchor),

            pressureLabel.leadingAnchor.constraint(equalTo: modeBadge.leadingAnchor),
            pressureLabel.topAnchor.constraint(equalTo: modeBadge.bottomAnchor, constant: 6),

            pressureMeter.leadingAnchor.constraint(equalTo: pressureLabel.trailingAnchor, constant: 8),
            pressureMeter.trailingAnchor.constraint(equalTo: timerLabel.trailingAnchor),
            pressureMeter.centerYAnchor.constraint(equalTo: pressureLabel.centerYAnchor),
            pressureMeter.heightAnchor.constraint(equalToConstant: 10)
        ])
    }

    private func layoutSideRail() {
        sideRail.backgroundColor = TinctureVault.softIvory.withAlphaComponent(0.92)
        sideRail.layer.cornerRadius = 4
        sideRail.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.4).cgColor
        sideRail.layer.borderWidth = 1
        sideRail.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(sideRail)

        let column = UIStackView(arrangedSubviews: [scorePlate, comboPlate, timerPlate])
        column.axis = .vertical
        column.spacing = 8
        column.distribution = .fillEqually
        column.translatesAutoresizingMaskIntoConstraints = false
        sideRail.addSubview(column)

        sealPanel.translatesAutoresizingMaskIntoConstraints = false
        sealPanel.pageCompleted = { [weak self] page in
            self?.onSealPageCompleted(page: page)
        }
        sideRail.addSubview(sealPanel)

        scorePlate.paint([TinctureVault.cobaltSky, TinctureVault.cobaltSky.withAlphaComponent(0.85)])
        comboPlate.paint([TinctureVault.amberFlame, TinctureVault.amberFlame.withAlphaComponent(0.85)])
        timerPlate.paint([TinctureVault.tranquilTeal, TinctureVault.tranquilTeal.withAlphaComponent(0.85)])
        timerPlate.isHidden = mode == .endless || mode == .zen

        NSLayoutConstraint.activate([
            sideRail.topAnchor.constraint(equalTo: topRibbon.bottomAnchor, constant: 10),
            sideRail.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            sideRail.widthAnchor.constraint(equalToConstant: HeftRuler.isPad ? 132 : HeftRuler.scaled(82)),

            column.topAnchor.constraint(equalTo: sideRail.topAnchor, constant: 8),
            column.leadingAnchor.constraint(equalTo: sideRail.leadingAnchor, constant: 6),
            column.trailingAnchor.constraint(equalTo: sideRail.trailingAnchor, constant: -6),
            column.bottomAnchor.constraint(equalTo: sealPanel.topAnchor, constant: -10),

            sealPanel.leadingAnchor.constraint(equalTo: sideRail.leadingAnchor, constant: 6),
            sealPanel.trailingAnchor.constraint(equalTo: sideRail.trailingAnchor, constant: -6),
            sealPanel.bottomAnchor.constraint(equalTo: sideRail.bottomAnchor, constant: -8),
            sealPanel.heightAnchor.constraint(equalToConstant: 64)
        ])
    }

    private func layoutArena() {
        arenaFrame.backgroundColor = TinctureVault.softIvory
        arenaFrame.layer.borderColor = TinctureVault.velvetNight.withAlphaComponent(0.55).cgColor
        arenaFrame.layer.borderWidth = 1.4
        arenaFrame.layer.cornerRadius = 6
        arenaFrame.layer.masksToBounds = true
        arenaFrame.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(arenaFrame)

        arenaHost.translatesAutoresizingMaskIntoConstraints = false
        arenaHost.backgroundColor = TinctureVault.parchment
        arenaHost.isOpaque = true
        arenaHost.allowsTransparency = false
        arenaFrame.addSubview(arenaHost)

        NSLayoutConstraint.activate([
            arenaFrame.topAnchor.constraint(equalTo: topRibbon.bottomAnchor, constant: 10),
            arenaFrame.leadingAnchor.constraint(equalTo: sideRail.trailingAnchor, constant: 10),
            arenaFrame.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            arenaFrame.bottomAnchor.constraint(equalTo: powerWheel.topAnchor, constant: -10),

            arenaHost.topAnchor.constraint(equalTo: arenaFrame.topAnchor, constant: 4),
            arenaHost.leadingAnchor.constraint(equalTo: arenaFrame.leadingAnchor, constant: 4),
            arenaHost.trailingAnchor.constraint(equalTo: arenaFrame.trailingAnchor, constant: -4),
            arenaHost.bottomAnchor.constraint(equalTo: arenaFrame.bottomAnchor, constant: -4),

            sideRail.bottomAnchor.constraint(equalTo: arenaFrame.bottomAnchor)
        ])

        comboPopper.text = ""
        comboPopper.font = GlyphScribe.heading(28, heavy: true)
        comboPopper.textColor = TinctureVault.hibiscus
        comboPopper.textAlignment = .center
        comboPopper.alpha = 0
        comboPopper.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(comboPopper)
        NSLayoutConstraint.activate([
            comboPopper.centerXAnchor.constraint(equalTo: arenaFrame.centerXAnchor),
            comboPopper.bottomAnchor.constraint(equalTo: arenaFrame.centerYAnchor, constant: 4),
            comboPopper.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 30),
            comboPopper.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -30)
        ])
    }

    private func layoutPower() {
        powerWheel.backgroundColor = TinctureVault.softIvory
        powerWheel.layer.cornerRadius = 4
        powerWheel.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.5).cgColor
        powerWheel.layer.borderWidth = 1
        powerWheel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(powerWheel)

        powerRail.axis = .horizontal
        powerRail.spacing = 16
        powerRail.distribution = .fillEqually
        powerRail.translatesAutoresizingMaskIntoConstraints = false
        powerWheel.addSubview(powerRail)

        let frostBtn = PowerStud(name: "Frost",
                                 emblem: "snowflake",
                                 hues: [TinctureVault.aquaFlare, TinctureVault.cobaltSky],
                                 cooldown: 12)
        frostBtn.grip = { [weak self] in self?.invokeFrost() }
        let purgeBtn = PowerStud(name: "Purge",
                                 emblem: "burst.fill",
                                 hues: [TinctureVault.amberFlame, TinctureVault.perilCrimson],
                                 cooldown: 18)
        purgeBtn.grip = { [weak self] in self?.invokePurge() }
        let tidyBtn = PowerStud(name: "Tidy",
                                emblem: "wand.and.stars",
                                hues: [TinctureVault.limeZest, TinctureVault.tranquilTeal],
                                cooldown: 10)
        tidyBtn.grip = { [weak self] in self?.invokeTidy() }

        powerRail.addArrangedSubview(frostBtn)
        powerRail.addArrangedSubview(purgeBtn)
        powerRail.addArrangedSubview(tidyBtn)
        self.frostBtn = frostBtn
        self.purgeBtn = purgeBtn
        self.tidyBtn = tidyBtn

        NSLayoutConstraint.activate([
            powerWheel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            powerWheel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            powerWheel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -8),
            powerWheel.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(72)),

            powerRail.topAnchor.constraint(equalTo: powerWheel.topAnchor, constant: 8),
            powerRail.leadingAnchor.constraint(equalTo: powerWheel.leadingAnchor, constant: 14),
            powerRail.trailingAnchor.constraint(equalTo: powerWheel.trailingAnchor, constant: -14),
            powerRail.bottomAnchor.constraint(equalTo: powerWheel.bottomAnchor, constant: -8)
        ])
    }

    private func layoutQuests() {
        guard mode == .order else { return }
        questHerald.backgroundColor = TinctureVault.parchment
        questHerald.layer.cornerRadius = 4
        questHerald.layer.borderColor = TinctureVault.hibiscus.withAlphaComponent(0.6).cgColor
        questHerald.layer.borderWidth = 0.8
        questHerald.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(questHerald)

        questScroll.numberOfLines = 0
        questScroll.font = GlyphScribe.body(11, medium: true)
        questScroll.textColor = TinctureVault.velvetNight
        questScroll.translatesAutoresizingMaskIntoConstraints = false
        questHerald.addSubview(questScroll)

        NSLayoutConstraint.activate([
            questHerald.topAnchor.constraint(equalTo: arenaFrame.topAnchor, constant: 8),
            questHerald.trailingAnchor.constraint(equalTo: arenaFrame.trailingAnchor, constant: -8),
            questHerald.widthAnchor.constraint(lessThanOrEqualTo: arenaFrame.widthAnchor, multiplier: 0.45),
            questScroll.topAnchor.constraint(equalTo: questHerald.topAnchor, constant: 6),
            questScroll.bottomAnchor.constraint(equalTo: questHerald.bottomAnchor, constant: -6),
            questScroll.leadingAnchor.constraint(equalTo: questHerald.leadingAnchor, constant: 8),
            questScroll.trailingAnchor.constraint(equalTo: questHerald.trailingAnchor, constant: -8)
        ])
    }

    private func kickoff() {
        let bounds = arenaHost.bounds
        guard bounds.width > 0, bounds.height > 0 else {
            DispatchQueue.main.async { [weak self] in self?.kickoff() }
            return
        }
        if stage.size != bounds.size {
            stage.size = bounds.size
            stage.scaleMode = .resizeFill
        }
        if arenaHost.scene !== stage {
            arenaHost.presentScene(stage)
        }
        stage.ignite(mode: mode)
        stageStarted = true
        scorePlate.updateValue("0")
        comboPlate.updateValue("0")
        sealPanel.reset()
        frostBtn?.resetCooldown()
        purgeBtn?.resetCooldown()
        tidyBtn?.resetCooldown()
        if let cap = WaveTuning.tuning(for: mode).countdown {
            timerPlate.updateValue(formatTime(cap))
            timerLabel.text = formatTime(cap)
        }
    }

    private func formatTime(_ t: TimeInterval) -> String {
        let mm = Int(t) / 60
        let ss = Int(t) % 60
        return String(format: "%d:%02d", mm, ss)
    }

    private func askExit() {
        stage.latch(paused: true)
        let dialog = ParchmentDialog(
            header: "Leave the Run?",
            lore: "Your progress will be saved. You can start a fresh run anytime.",
            theme: .cool,
            glyphName: "door.left.hand.open",
            choices: [
                .init(label: "Stay", hues: [TinctureVault.aquaFlare, TinctureVault.cobaltSky]) { [weak self] in
                    self?.stage.latch(paused: false)
                },
                .init(label: "Go Home", hues: [TinctureVault.emberRose, TinctureVault.perilCrimson]) { [weak self] in
                    self?.bailOut()
                }
            ]
        )
        present(dialog, animated: true)
    }

    private func togglePause() {
        stage.latch(paused: true)
        let dialog = ParchmentDialog(
            header: "Take a Breath",
            lore: "Game paused. Tap continue to dive back in.",
            theme: .warm,
            glyphName: "pause.fill",
            choices: [
                .init(label: "Continue", hues: [TinctureVault.peachBloom, TinctureVault.hibiscus]) { [weak self] in
                    self?.stage.latch(paused: false)
                },
                .init(label: "Restart", hues: [TinctureVault.aquaFlare, TinctureVault.cobaltSky]) { [weak self] in
                    self?.kickoff()
                },
                .init(label: "Quit", hues: [TinctureVault.cinderGrey, TinctureVault.cinderGrey]) { [weak self] in
                    self?.bailOut()
                }
            ]
        )
        present(dialog, animated: true)
    }

    private func invokeFrost() { stage.hush() }
    private func invokePurge() { stage.purge() }
    private func invokeTidy()  { stage.relieve() }

    private func sealTint(for verdict: MeldVerdict) -> UIColor {
        if verdict.shape == .kong { return TinctureVault.hibiscus }
        guard let family = verdict.tiles.first?.glyph.family else {
            return TinctureVault.velvetNight
        }
        switch family {
        case .character: return TinctureVault.suitChar
        case .dot:       return TinctureVault.suitDots
        case .bamboo:    return TinctureVault.suitTiao
        }
    }

    private func onSealPageCompleted(page: Int) {
        let bonus = 100 * page
        stage.awardBonus(bonus)
        flashPageBanner(text: "PAGE SEALED  +\(bonus)")
        ChimeWarble.ring(.triumph)
        QuiverPulse.stir(.boom)
    }

    private func flashPageBanner(text: String) {
        let banner = UILabel()
        banner.text = text
        banner.textColor = TinctureVault.softIvory
        banner.backgroundColor = TinctureVault.hibiscus
        banner.font = GlyphScribe.heading(13, heavy: true)
        banner.textAlignment = .center
        banner.layer.cornerRadius = 3
        banner.clipsToBounds = true
        banner.alpha = 0
        banner.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(banner)
        NSLayoutConstraint.activate([
            banner.centerXAnchor.constraint(equalTo: arenaFrame.centerXAnchor),
            banner.topAnchor.constraint(equalTo: arenaFrame.topAnchor, constant: 14),
            banner.heightAnchor.constraint(equalToConstant: 28),
            banner.widthAnchor.constraint(greaterThanOrEqualToConstant: 180)
        ])
        banner.layoutIfNeeded()
        banner.transform = CGAffineTransform(translationX: 0, y: -10).scaledBy(x: 0.7, y: 0.7)
        UIView.animate(withDuration: 0.25,
                       delay: 0,
                       usingSpringWithDamping: 0.6,
                       initialSpringVelocity: 0.6,
                       options: []) {
            banner.alpha = 1
            banner.transform = .identity
        } completion: { _ in
            UIView.animate(withDuration: 0.4, delay: 0.9, options: []) {
                banner.alpha = 0
                banner.transform = CGAffineTransform(translationX: 0, y: -16)
            } completion: { _ in
                banner.removeFromSuperview()
            }
        }
    }

    private func bailOut() {
        quitting = true
        stage.endRun(victory: false)
        dismiss(animated: true)
    }
}

extension ArenaController: BoutStageObserver {

    func boutDidUpdate(score: Int, streak: Int, streakPeak: Int, pressure: CGFloat) {
        scorePlate.updateValue("\(score)")
        comboPlate.updateValue("x\(max(streak, 1))")
        pressureMeter.ratio = pressure
    }

    func boutDidCelebrate(verdict: MeldVerdict, comboScale: Double) {
        let label: String
        switch verdict.shape {
        case .triple: label = "Triplet!"
        case .run:    label = "Run!"
        case .kong:   label = "KONG!"
        }
        let multiplier = comboScale > 1.05 ? " x\(String(format: "%.1f", comboScale))" : ""
        comboPopper.text = label + multiplier
        comboPopper.alpha = 0
        comboPopper.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        UIView.animate(withDuration: 0.22,
                       delay: 0,
                       usingSpringWithDamping: 0.6,
                       initialSpringVelocity: 0.6,
                       options: []) {
            self.comboPopper.alpha = 1
            self.comboPopper.transform = .identity
        } completion: { _ in
            UIView.animate(withDuration: 0.4, delay: 0.45) {
                self.comboPopper.alpha = 0
                self.comboPopper.transform = CGAffineTransform(translationX: 0, y: -22)
            }
        }
        sealPanel.stamp(tint: sealTint(for: verdict))
    }

    func boutDidReachQuestMilestone(quests: [QuestErrand]) {
        let lines = quests.map { q -> String in
            let mark = q.isFinished ? "✓" : "□"
            return "\(mark) \(q.phrasing) — \(q.done)/\(q.goal)"
        }
        questScroll.text = lines.joined(separator: "\n")
    }

    func boutDidFinish(victory: Bool, ledger: WaveLedger) {
        if quitting { return }
        let title = victory ? "Run Complete" : "Stage Overflow"
        let lore = "Score \(ledger.score)\nMelds \(ledger.meldCount) · Peak Chain \(ledger.streakPeak)"
        let theme: ParchmentTheme = victory ? .triumph : .peril
        let glyph = victory ? "trophy.fill" : "exclamationmark.triangle.fill"
        let dialog = ParchmentDialog(
            header: title,
            lore: lore,
            theme: theme,
            glyphName: glyph,
            choices: [
                .init(label: "Play Again", hues: [TinctureVault.peachBloom, TinctureVault.hibiscus]) { [weak self] in
                    self?.kickoff()
                },
                .init(label: "Home", hues: [TinctureVault.aquaFlare, TinctureVault.cobaltSky]) { [weak self] in
                    self?.dismiss(animated: true)
                }
            ]
        )
        ChimeWarble.ring(victory ? .triumph : .peril)
        QuiverPulse.toll(success: victory)
        present(dialog, animated: true)
    }

    func boutDidTick(timeLeft: TimeInterval?) {
        guard let t = timeLeft else { return }
        timerPlate.updateValue(formatTime(t))
        timerLabel.text = formatTime(t)
    }

    func boutDidPeril(peril: Bool) {
        UIView.animate(withDuration: 0.3) {
            self.arenaFrame.layer.borderColor = peril
                ? TinctureVault.perilCrimson.cgColor
                : TinctureVault.velvetNight.withAlphaComponent(0.55).cgColor
        }
    }
}

final class PowerStud: UIControl {

    private let canvas = UIView()
    private let stripe = UIView()
    private let glyph = UIImageView()
    private let scribe = UILabel()
    private let chillVeil = UIView()
    private let countdownLabel = UILabel()
    private let cooldown: TimeInterval
    private var cooldownEndsAt: TimeInterval = 0
    private var ticker: CADisplayLink?
    var grip: (() -> Void)?

    var isOnCooldown: Bool { remaining > 0 }
    private var remaining: TimeInterval {
        max(0, cooldownEndsAt - CACurrentMediaTime())
    }

    init(name: String, emblem: String, hues: [UIColor], cooldown: TimeInterval) {
        self.cooldown = cooldown
        super.init(frame: .zero)

        canvas.backgroundColor = TinctureVault.softIvory
        canvas.layer.cornerRadius = 4
        canvas.layer.borderColor = (hues.first ?? TinctureVault.cinderGrey).cgColor
        canvas.layer.borderWidth = 1.2
        canvas.translatesAutoresizingMaskIntoConstraints = false
        canvas.isUserInteractionEnabled = false
        addSubview(canvas)

        stripe.backgroundColor = hues.first ?? TinctureVault.cinderGrey
        stripe.translatesAutoresizingMaskIntoConstraints = false
        stripe.isUserInteractionEnabled = false
        canvas.addSubview(stripe)

        glyph.image = UIImage(systemName: emblem)
        glyph.tintColor = hues.first ?? TinctureVault.cinderGrey
        glyph.contentMode = .scaleAspectFit
        glyph.preferredSymbolConfiguration = .init(pointSize: 18, weight: .heavy)
        glyph.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(glyph)

        scribe.text = name.uppercased()
        scribe.textColor = TinctureVault.velvetNight
        scribe.font = GlyphScribe.heading(11, heavy: true)
        scribe.textAlignment = .center
        scribe.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(scribe)

        chillVeil.backgroundColor = TinctureVault.softIvory.withAlphaComponent(0.85)
        chillVeil.isHidden = true
        chillVeil.isUserInteractionEnabled = false
        chillVeil.translatesAutoresizingMaskIntoConstraints = false
        chillVeil.layer.cornerRadius = 4
        chillVeil.clipsToBounds = true
        canvas.addSubview(chillVeil)

        countdownLabel.font = GlyphScribe.digit(20)
        countdownLabel.textColor = TinctureVault.hibiscus
        countdownLabel.textAlignment = .center
        countdownLabel.isHidden = true
        countdownLabel.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(countdownLabel)

        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: topAnchor),
            canvas.leadingAnchor.constraint(equalTo: leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: bottomAnchor),

            stripe.topAnchor.constraint(equalTo: canvas.topAnchor),
            stripe.leadingAnchor.constraint(equalTo: canvas.leadingAnchor),
            stripe.trailingAnchor.constraint(equalTo: canvas.trailingAnchor),
            stripe.heightAnchor.constraint(equalToConstant: 4),

            glyph.topAnchor.constraint(equalTo: stripe.bottomAnchor, constant: 6),
            glyph.centerXAnchor.constraint(equalTo: canvas.centerXAnchor),
            glyph.widthAnchor.constraint(equalToConstant: 22),
            glyph.heightAnchor.constraint(equalToConstant: 22),

            scribe.topAnchor.constraint(equalTo: glyph.bottomAnchor, constant: 4),
            scribe.leadingAnchor.constraint(equalTo: canvas.leadingAnchor),
            scribe.trailingAnchor.constraint(equalTo: canvas.trailingAnchor),

            chillVeil.topAnchor.constraint(equalTo: canvas.topAnchor),
            chillVeil.leadingAnchor.constraint(equalTo: canvas.leadingAnchor),
            chillVeil.trailingAnchor.constraint(equalTo: canvas.trailingAnchor),
            chillVeil.bottomAnchor.constraint(equalTo: canvas.bottomAnchor),

            countdownLabel.centerXAnchor.constraint(equalTo: canvas.centerXAnchor),
            countdownLabel.centerYAnchor.constraint(equalTo: canvas.centerYAnchor)
        ])

        addTarget(self, action: #selector(prick), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: .touchDown)
        addTarget(self, action: #selector(restore), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    required init?(coder: NSCoder) { fatalError() }

    func resetCooldown() {
        cooldownEndsAt = 0
        ticker?.invalidate()
        ticker = nil
        chillVeil.isHidden = true
        countdownLabel.isHidden = true
    }

    private func beginCooldown() {
        cooldownEndsAt = CACurrentMediaTime() + cooldown
        chillVeil.isHidden = false
        countdownLabel.isHidden = false
        ticker?.invalidate()
        let link = CADisplayLink(target: self, selector: #selector(advance))
        link.add(to: .main, forMode: .common)
        ticker = link
        advance()
    }

    @objc private func advance() {
        let left = remaining
        if left <= 0 {
            ticker?.invalidate()
            ticker = nil
            chillVeil.isHidden = true
            countdownLabel.isHidden = true
            return
        }
        countdownLabel.text = "\(Int(ceil(left)))"
    }

    @objc private func prick() {
        guard !isOnCooldown else {
            QuiverPulse.stir(.nudge)
            return
        }
        QuiverPulse.stir(.snap)
        ChimeWarble.ring(.pop)
        grip?()
        beginCooldown()
    }
    @objc private func squish() {
        UIView.animate(withDuration: 0.1) { self.transform = CGAffineTransform(scaleX: 0.92, y: 0.92) }
    }
    @objc private func restore() {
        UIView.animate(withDuration: 0.22, delay: 0,
                       usingSpringWithDamping: 0.55, initialSpringVelocity: 0.5,
                       options: [.beginFromCurrentState]) {
            self.transform = .identity
        }
    }
}
