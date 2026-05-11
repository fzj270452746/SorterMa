//
//  ArenaController.swift
//  SorterMa
//

import SpriteKit
import UIKit

final class ArenaController: UIViewController {

    var mode: BoutMode = .endless

    private let backdrop = SpeckBackdrop()
    private let bannerHud = UIView()
    private let scorePlate = ChipMedallion(emblem: "star.fill", caption: "SCORE")
    private let comboPlate = ChipMedallion(emblem: "flame.fill", caption: "COMBO")
    private let timerPlate = ChipMedallion(emblem: "stopwatch.fill", caption: "TIME")
    private let pressureMeter = TallyMeter()
    private let pressureLabel = UILabel()
    private let arenaHost = SKView()
    private let pauseStud = CircleStud(glyphName: "pause.fill",
                                       hues: [TinctureVault.duskPlum, TinctureVault.orchid])
    private let homeStud = CircleStud(glyphName: "house.fill",
                                      hues: [TinctureVault.cobaltSky, TinctureVault.aquaFlare])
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
        view.backgroundColor = TinctureVault.voidBlack
        layoutBackdrop()
        layoutHud()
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

    private func layoutHud() {
        bannerHud.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bannerHud)

        NSLayoutConstraint.activate([
            bannerHud.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 6),
            bannerHud.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 14),
            bannerHud.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -14),
            bannerHud.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(120))
        ])

        homeStud.grip = { [weak self] in self?.askExit() }
        pauseStud.grip = { [weak self] in self?.togglePause() }

        bannerHud.addSubview(homeStud)
        bannerHud.addSubview(pauseStud)
        homeStud.translatesAutoresizingMaskIntoConstraints = false
        pauseStud.translatesAutoresizingMaskIntoConstraints = false

        let chipRow = UIStackView(arrangedSubviews: [scorePlate, comboPlate, timerPlate])
        chipRow.axis = .horizontal
        chipRow.spacing = 8
        chipRow.distribution = .fillEqually
        chipRow.translatesAutoresizingMaskIntoConstraints = false
        bannerHud.addSubview(chipRow)
        scorePlate.paint([TinctureVault.cobaltSky, TinctureVault.orchid])
        comboPlate.paint([TinctureVault.amberFlame, TinctureVault.hibiscus])
        timerPlate.paint([TinctureVault.tranquilTeal, TinctureVault.aquaFlare])
        timerPlate.isHidden = mode == .endless || mode == .zen

        pressureLabel.text = "STAGE PRESSURE"
        pressureLabel.textColor = UIColor.white.withAlphaComponent(0.7)
        pressureLabel.font = GlyphScribe.body(11, medium: true)
        bannerHud.addSubview(pressureLabel)
        bannerHud.addSubview(pressureMeter)
        pressureLabel.translatesAutoresizingMaskIntoConstraints = false
        pressureMeter.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            homeStud.leadingAnchor.constraint(equalTo: bannerHud.leadingAnchor),
            homeStud.topAnchor.constraint(equalTo: bannerHud.topAnchor),
            homeStud.widthAnchor.constraint(equalToConstant: 44),
            homeStud.heightAnchor.constraint(equalToConstant: 44),

            pauseStud.trailingAnchor.constraint(equalTo: bannerHud.trailingAnchor),
            pauseStud.topAnchor.constraint(equalTo: bannerHud.topAnchor),
            pauseStud.widthAnchor.constraint(equalToConstant: 44),
            pauseStud.heightAnchor.constraint(equalToConstant: 44),

            chipRow.leadingAnchor.constraint(equalTo: homeStud.trailingAnchor, constant: 8),
            chipRow.trailingAnchor.constraint(equalTo: pauseStud.leadingAnchor, constant: -8),
            chipRow.topAnchor.constraint(equalTo: bannerHud.topAnchor),
            chipRow.heightAnchor.constraint(equalToConstant: 56),

            pressureLabel.leadingAnchor.constraint(equalTo: bannerHud.leadingAnchor),
            pressureLabel.topAnchor.constraint(equalTo: chipRow.bottomAnchor, constant: 12),

            pressureMeter.leadingAnchor.constraint(equalTo: bannerHud.leadingAnchor),
            pressureMeter.trailingAnchor.constraint(equalTo: bannerHud.trailingAnchor),
            pressureMeter.topAnchor.constraint(equalTo: pressureLabel.bottomAnchor, constant: 6),
            pressureMeter.heightAnchor.constraint(equalToConstant: 14)
        ])
    }

    private func layoutArena() {
        arenaHost.translatesAutoresizingMaskIntoConstraints = false
        arenaHost.backgroundColor = TinctureVault.voidBlack
        arenaHost.isOpaque = true
        arenaHost.allowsTransparency = false
        view.addSubview(arenaHost)

        NSLayoutConstraint.activate([
            arenaHost.topAnchor.constraint(equalTo: bannerHud.bottomAnchor, constant: 8),
            arenaHost.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            arenaHost.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            arenaHost.bottomAnchor.constraint(equalTo: powerRail.topAnchor, constant: -8)
        ])

        comboPopper.text = ""
        comboPopper.font = GlyphScribe.heading(28, heavy: true)
        comboPopper.textColor = .white
        comboPopper.textAlignment = .center
        comboPopper.alpha = 0
        comboPopper.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(comboPopper)
        NSLayoutConstraint.activate([
            comboPopper.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            comboPopper.bottomAnchor.constraint(equalTo: arenaHost.centerYAnchor, constant: 4),
            comboPopper.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 30),
            comboPopper.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -30)
        ])
    }

    private func layoutPower() {
        powerRail.axis = .horizontal
        powerRail.spacing = 14
        powerRail.distribution = .fillEqually
        powerRail.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(powerRail)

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
            powerRail.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 18),
            powerRail.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -18),
            powerRail.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -6),
            powerRail.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(54))
        ])
    }

    private func layoutQuests() {
        guard mode == .order else { return }
        questHerald.backgroundColor = UIColor.black.withAlphaComponent(0.32)
        questHerald.layer.cornerRadius = 14
        questHerald.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(questHerald)

        questScroll.numberOfLines = 0
        questScroll.font = GlyphScribe.body(12, medium: true)
        questScroll.textColor = .white
        questScroll.translatesAutoresizingMaskIntoConstraints = false
        questHerald.addSubview(questScroll)

        NSLayoutConstraint.activate([
            questHerald.topAnchor.constraint(equalTo: bannerHud.bottomAnchor, constant: 4),
            questHerald.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 14),
            questHerald.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -14),
            questScroll.topAnchor.constraint(equalTo: questHerald.topAnchor, constant: 8),
            questScroll.bottomAnchor.constraint(equalTo: questHerald.bottomAnchor, constant: -8),
            questScroll.leadingAnchor.constraint(equalTo: questHerald.leadingAnchor, constant: 12),
            questScroll.trailingAnchor.constraint(equalTo: questHerald.trailingAnchor, constant: -12)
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
        frostBtn?.resetCooldown()
        purgeBtn?.resetCooldown()
        tidyBtn?.resetCooldown()
        if let cap = WaveTuning.tuning(for: mode).countdown {
            timerPlate.updateValue(formatTime(cap))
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
    }

    func boutDidPeril(peril: Bool) {
        UIView.animate(withDuration: 0.3) {
            self.view.backgroundColor = peril ? TinctureVault.perilCrimson.withAlphaComponent(0.18) : TinctureVault.voidBlack
        }
    }
}

final class PowerStud: UIControl {

    private let plate = PlinthGradient(hues: [TinctureVault.cobaltSky, TinctureVault.orchid])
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
        plate.dye(with: hues)
        glyph.image = UIImage(systemName: emblem)
        glyph.tintColor = .white
        glyph.contentMode = .scaleAspectFit
        glyph.preferredSymbolConfiguration = .init(pointSize: 16, weight: .heavy)
        scribe.text = name
        scribe.textColor = .white
        scribe.font = GlyphScribe.heading(10, heavy: true)
        scribe.textAlignment = .center

        addSubview(plate)
        plate.translatesAutoresizingMaskIntoConstraints = false
        plate.isUserInteractionEnabled = false
        let column = UIStackView(arrangedSubviews: [glyph, scribe])
        column.axis = .vertical
        column.alignment = .center
        column.spacing = 2
        column.translatesAutoresizingMaskIntoConstraints = false
        column.isUserInteractionEnabled = false
        addSubview(column)

        chillVeil.backgroundColor = UIColor.black.withAlphaComponent(0.55)
        chillVeil.isHidden = true
        chillVeil.isUserInteractionEnabled = false
        chillVeil.translatesAutoresizingMaskIntoConstraints = false
        addSubview(chillVeil)

        countdownLabel.font = GlyphScribe.digit(16)
        countdownLabel.textColor = .white
        countdownLabel.textAlignment = .center
        countdownLabel.isHidden = true
        countdownLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(countdownLabel)

        NSLayoutConstraint.activate([
            plate.topAnchor.constraint(equalTo: topAnchor),
            plate.leadingAnchor.constraint(equalTo: leadingAnchor),
            plate.trailingAnchor.constraint(equalTo: trailingAnchor),
            plate.bottomAnchor.constraint(equalTo: bottomAnchor),
            glyph.widthAnchor.constraint(equalToConstant: 18),
            glyph.heightAnchor.constraint(equalToConstant: 18),
            column.centerXAnchor.constraint(equalTo: centerXAnchor),
            column.centerYAnchor.constraint(equalTo: centerYAnchor),
            chillVeil.topAnchor.constraint(equalTo: topAnchor),
            chillVeil.leadingAnchor.constraint(equalTo: leadingAnchor),
            chillVeil.trailingAnchor.constraint(equalTo: trailingAnchor),
            chillVeil.bottomAnchor.constraint(equalTo: bottomAnchor),
            countdownLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            countdownLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 10
        layer.shadowOffset = .init(width: 0, height: 4)

        addTarget(self, action: #selector(prick), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: .touchDown)
        addTarget(self, action: #selector(restore), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        plate.layer.cornerRadius = HeftRuler.corner(14)
        plate.clipsToBounds = true
        chillVeil.layer.cornerRadius = HeftRuler.corner(14)
        chillVeil.clipsToBounds = true
    }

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
