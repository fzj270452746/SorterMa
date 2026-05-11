//
//  BoutStage.swift
//  SorterMa
//

import SpriteKit
import UIKit

protocol BoutStageObserver: AnyObject {
    func boutDidUpdate(score: Int, streak: Int, streakPeak: Int, pressure: CGFloat)
    func boutDidCelebrate(verdict: MeldVerdict, comboScale: Double)
    func boutDidReachQuestMilestone(quests: [QuestErrand])
    func boutDidFinish(victory: Bool, ledger: WaveLedger)
    func boutDidTick(timeLeft: TimeInterval?)
    func boutDidPeril(peril: Bool)
}

final class BoutStage: SKScene {

    weak var observer: BoutStageObserver?

    private(set) var mode: BoutMode = .endless
    private(set) var tuning: WaveTuning = WaveTuning.tuning(for: .endless)
    private(set) var ledger = WaveLedger()

    private var brew = TileBrew()
    private var lanes: [TileFamily: StagingLane] = [:]
    private var stowRow: StowRow!
    private var tileCell: CGSize = .zero
    private var heraldLabel: SKLabelNode?

    private var spawnCadence: TimeInterval = 1.6
    private var lastSpawnStamp: TimeInterval = 0
    private var lastCadenceStamp: TimeInterval = 0
    private var lastTickStamp: TimeInterval = 0
    private var frozenUntil: TimeInterval = 0
    private var timeLeft: TimeInterval = 0
    private var paused2: Bool = false
    private var finished: Bool = false
    private var combo: Int = 0
    private var comboFadeAt: TimeInterval = 0

    private var graspedTile: TileSprite?
    private var graspOrigin: CGPoint = .zero
    private var graspSource: GraspSource = .none
    private var graspStartStamp: TimeInterval = 0

    private enum GraspSource {
        case none
        case lane(TileFamily)
        case stow(Int)
    }

    private var perilLit = false

    override func didMove(to view: SKView) {
        backgroundColor = TinctureVault.voidBlack
        buildBackdrop()
    }

    func ignite(mode: BoutMode) {
        self.mode = mode
        self.tuning = WaveTuning.tuning(for: mode)
        brew = TileBrew(allowFlairs: mode != .zen)
        spawnCadence = tuning.initialCadence
        lastSpawnStamp = 0
        lastCadenceStamp = 0
        lastTickStamp = 0
        frozenUntil = 0
        timeLeft = tuning.countdown ?? 0
        paused2 = false
        finished = false
        combo = 0
        perilLit = false
        ledger.reset(quests: mode == .order ? QuestForge.brewBatch() : [])
        removeAllChildren()
        lanes.removeAll()
        buildBackdrop()
        layoutStageGeometry()
    }

    func relayoutForResize() {
        guard size.width > 0, size.height > 0 else { return }
        removeAllChildren()
        lanes.removeAll()
        buildBackdrop()
        layoutStageGeometry()
    }

    private func buildBackdrop() {
        let grad = SKShapeNode(rect: CGRect(origin: .zero, size: size))
        grad.fillColor = TinctureVault.voidBlack
        grad.strokeColor = .clear
        grad.position = .zero
        grad.zPosition = -100
        addChild(grad)

        for _ in 0..<20 {
            let orb = SKShapeNode(circleOfRadius: CGFloat.random(in: 1.2...3.2))
            orb.position = CGPoint(x: CGFloat.random(in: 0...size.width),
                                   y: CGFloat.random(in: 0...size.height))
            orb.fillColor = UIColor.white.withAlphaComponent(CGFloat.random(in: 0.12...0.42))
            orb.strokeColor = .clear
            orb.zPosition = -99
            addChild(orb)
            let dur = Double.random(in: 2.4...4.6)
            orb.run(SKAction.repeatForever(SKAction.sequence([
                SKAction.fadeAlpha(to: 0.05, duration: dur),
                SKAction.fadeAlpha(to: 0.5, duration: dur)
            ])))
        }
    }

    private func layoutStageGeometry() {
        let padX: CGFloat = 12
        let padTop: CGFloat = 10
        let padBottom: CGFloat = 12

        let chuteHeight: CGFloat = 24
        let stowHeight: CGFloat = 78
        let laneGap: CGFloat = 8

        let laneWidth = size.width - padX * 2
        let laneArea = size.height - chuteHeight - stowHeight - padTop - padBottom - laneGap * 3
        let laneHeight = max(72, laneArea / 3)

        let perCol: Int = 6
        let cellW = (laneWidth - 36) / CGFloat(perCol)
        let cellWClamped = min(cellW, 64)

        let headerSpace: CGFloat = 36
        let footerSpace: CGFloat = 8
        let usableLaneH = max(40, laneHeight - headerSpace - footerSpace)
        let rowGap: CGFloat = 6

        let aspect: CGFloat = 1.3
        let rowsTarget = 2
        var cellH = min(cellWClamped * aspect,
                        (usableLaneH - rowGap * CGFloat(rowsTarget - 1)) / CGFloat(rowsTarget))
        cellH = max(28, cellH)
        let finalCellW = min(cellWClamped, cellH / aspect)
        var rows = max(1, Int((usableLaneH + rowGap) / (cellH + rowGap)))
        if rows < 2 {
            cellH = max(28, (usableLaneH - rowGap) / 2)
            rows = max(1, Int((usableLaneH + rowGap) / (cellH + rowGap)))
        }
        tileCell = CGSize(width: finalCellW, height: cellH)

        let perRow = max(1, Int((laneWidth - 24 + 8) / (tileCell.width + 8)))
        let cap = tuning.stageCapacity
        let visibleCap = min(cap, perRow * rows)

        var y = size.height - padTop - chuteHeight - laneHeight / 2 - laneGap

        for family in [TileFamily.character, .dot, .bamboo] {
            let lane = StagingLane(family: family,
                                   capacity: cap,
                                   visibleCap: visibleCap,
                                   size: CGSize(width: laneWidth, height: laneHeight),
                                   cellSize: tileCell)
            lane.position = CGPoint(x: size.width / 2, y: y)
            lane.zPosition = 2
            addChild(lane)
            lanes[family] = lane
            y -= (laneHeight + laneGap)
        }

        stowRow = StowRow(slotCount: tuning.stowCards,
                          size: CGSize(width: laneWidth, height: stowHeight),
                          cellSize: tileCell)
        stowRow.position = CGPoint(x: size.width / 2,
                                   y: padBottom + stowHeight / 2)
        stowRow.zPosition = 3
        addChild(stowRow)

        let chute = SKShapeNode(rectOf: CGSize(width: laneWidth, height: 6), cornerRadius: 3)
        chute.fillColor = TinctureVault.orchid.withAlphaComponent(0.55)
        chute.strokeColor = .clear
        chute.position = CGPoint(x: size.width / 2, y: size.height - padTop - chuteHeight / 2)
        chute.zPosition = 1
        addChild(chute)
    }

    // MARK: - Update

    override func update(_ currentTime: TimeInterval) {
        guard !paused2, !finished else { return }

        if lastTickStamp == 0 { lastTickStamp = currentTime }
        let dt = currentTime - lastTickStamp
        lastTickStamp = currentTime
        ledger.tick(dt)

        if lastSpawnStamp == 0 { lastSpawnStamp = currentTime }
        if lastCadenceStamp == 0 { lastCadenceStamp = currentTime }

        if currentTime >= frozenUntil,
           currentTime - lastSpawnStamp >= spawnCadence {
            lastSpawnStamp = currentTime
            spillTile()
        }

        if currentTime - lastCadenceStamp >= tuning.dropEvery {
            lastCadenceStamp = currentTime
            spawnCadence = max(tuning.minimumCadence, spawnCadence - tuning.cadenceDrop)
        }

        if let cap = tuning.countdown {
            timeLeft = max(0, cap - ledger.elapsed)
            observer?.boutDidTick(timeLeft: timeLeft)
            if timeLeft <= 0 { endRun(victory: mode == .order ? ledger.allQuestsDone : true) }
        } else {
            observer?.boutDidTick(timeLeft: nil)
        }

        if mode == .order, ledger.allQuestsDone {
            endRun(victory: true)
        }

        updatePressure(currentTime)
        if currentTime > comboFadeAt && combo > 0 {
            combo = 0
            ledger.resetStreak()
            pushHud()
        }
    }

    private func updatePressure(_ currentTime: TimeInterval) {
        let pressure = stageStress()
        observer?.boutDidUpdate(score: ledger.score,
                                 streak: ledger.streak,
                                 streakPeak: ledger.streakPeak,
                                 pressure: pressure)
        let peril = pressure >= 0.85
        if peril != perilLit {
            perilLit = peril
            observer?.boutDidPeril(peril: peril)
            if peril { ChimeWarble.ring(.peril); QuiverPulse.stir(.boom) }
        }
        if tuning.allowFailure && pressure >= 1.0 {
            endRun(victory: false)
        }
    }

    private func stageStress() -> CGFloat {
        let laneStress = lanes.values.map { $0.stress }.max() ?? 0
        return laneStress
    }

    // MARK: - Spawn

    private func spillTile() {
        let glyph = brew.conjure()
        let tile = TileSprite(glyph: glyph, size: tileCell)
        let lane = lanes[glyph.family]!
        let slot = lane.loadHome(for: tile)
        let spawnPoint = CGPoint(x: CGFloat.random(in: size.width * 0.2...size.width * 0.8),
                                 y: size.height - 24)
        tile.position = convert(spawnPoint, to: lane)
        lane.addChild(tile)
        lane.enroll(tile)
        ChimeWarble.ring(.drop)
        tile.dock(at: slot, animated: true) { [weak self] in
            self?.checkMelds(in: lane)
        }
    }

    // MARK: - Meld detection

    private func checkMelds(in lane: StagingLane) {
        let verdicts = MeldArbiter.detect(in: lane)
        guard !verdicts.isEmpty else { return }
        combo += verdicts.count
        comboFadeAt = ledger.elapsed + 3.2
        let scale = 1.0 + Double(combo - 1) * 0.2

        for verdict in verdicts {
            applyFlairEffects(for: verdict)
            ledger.registerVerdict(verdict, comboScale: scale)
            observer?.boutDidCelebrate(verdict: verdict, comboScale: scale)
            lane.dismissTiles(verdict.tiles)
            for sp in verdict.tiles {
                dazzle(at: convert(sp.position, from: lane))
                sp.dazzleAndVanish {}
            }
            ChimeWarble.ring(verdict.shape == .kong ? .cascade : .snap)
            QuiverPulse.stir(verdict.shape == .kong ? .boom : .snap)
        }

        if mode == .order {
            observer?.boutDidReachQuestMilestone(quests: ledger.quests)
        }

        CairnStore.totalMelds += verdicts.count
        if ledger.streakPeak > CairnStore.longestChain {
            CairnStore.longestChain = ledger.streakPeak
        }

        lane.rearrange(animated: true)
    }

    private func applyFlairEffects(for verdict: MeldVerdict) {
        for tile in verdict.tiles {
            switch tile.glyph.flair {
            case .frosty:
                frozenUntil = lastTickStamp + 3.0
            case .spark:
                detonateBomb(of: tile.glyph.family)
            case .magnet:
                break
            case .golden, .lockjaw, .mundane: break
            }
        }
    }

    private func detonateBomb(of family: TileFamily) {
        guard let lane = lanes[family] else { return }
        let victims = Array(lane.residents.prefix(4))
        lane.dismissTiles(victims)
        for sp in victims { sp.dazzleAndVanish {} }
        ChimeWarble.ring(.cascade)
        QuiverPulse.stir(.boom)
    }

    private func dazzle(at point: CGPoint) {
        let hues: [UIColor] = [.systemYellow, .systemOrange, .systemPink, .white, .cyan]
        for _ in 0..<10 {
            let r = CGFloat.random(in: 2...5)
            let speck = SKShapeNode(circleOfRadius: r)
            speck.fillColor = hues.randomElement()!
            speck.strokeColor = .clear
            speck.position = point
            speck.zPosition = 40
            addChild(speck)
            let dx = CGFloat.random(in: -60...60)
            let dy = CGFloat.random(in: -60...60)
            let dur = Double.random(in: 0.4...0.7)
            let group = SKAction.group([
                SKAction.moveBy(x: dx, y: dy, duration: dur),
                SKAction.fadeOut(withDuration: dur)
            ])
            speck.run(SKAction.sequence([group, SKAction.removeFromParent()]))
        }
    }

    // MARK: - Touches (drag-n-drop)

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard !paused2, !finished else { return }
        guard let t = touches.first else { return }
        let p = t.location(in: self)
        graspOrigin = p

        // stow pickup
        let pInStow = convert(p, to: stowRow)
        if let sp = stowRow.tileAt(point: pInStow) {
            grab(sprite: sp, from: .stow(stowRow.evacuate(sp) ?? -1), startPoint: p)
            return
        }

        // lane pickup
        for (fam, lane) in lanes {
            let pInLane = convert(p, to: lane)
            for sp in lane.residents.reversed() {
                let rect = CGRect(x: sp.position.x - tileCell.width / 2,
                                  y: sp.position.y - tileCell.height / 2,
                                  width: tileCell.width,
                                  height: tileCell.height)
                if rect.contains(pInLane), !sp.lockedFast {
                    lane.dismiss(sp)
                    grab(sprite: sp, from: .lane(fam), startPoint: p)
                    return
                }
            }
        }
    }

    private func grab(sprite: TileSprite, from source: GraspSource, startPoint: CGPoint) {
        graspedTile = sprite
        graspSource = source
        graspStartStamp = ledger.elapsed
        sprite.removeFromParent()
        addChild(sprite)
        sprite.zPosition = 60
        let world = convert(startPoint, from: sprite.parent ?? self)
        sprite.position = world
        sprite.setScale(1.1)
        QuiverPulse.stir(.nudge)
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let tile = graspedTile, let t = touches.first else { return }
        let p = t.location(in: self)
        tile.position = p
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        defer {
            graspedTile?.setScale(1.0)
            graspedTile = nil
            graspSource = .none
        }
        guard let tile = graspedTile, let t = touches.first else { return }
        let p = t.location(in: self)

        // drop on stow?
        let pInStow = convert(p, to: stowRow)
        if stowRow.localBounds.contains(pInStow) {
            if let emptyIdx = stowRow.nearestEmptyIndex(to: pInStow) {
                stowRow.park(tile, at: emptyIdx)
                QuiverPulse.stir(.snap)
                return
            }
        }

        // drop on lane?
        if let lane = laneUnderPoint(p), lane.family == tile.glyph.family, lane.canAccept() {
            let pInLane = convert(p, to: lane)
            tile.removeFromParent()
            lane.addChild(tile)
            tile.position = pInLane
            lane.enroll(tile)
            QuiverPulse.stir(.snap)
            checkMelds(in: lane)
            return
        }

        // bounce back
        bounceBack(tile: tile)
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        if let tile = graspedTile { bounceBack(tile: tile) }
        graspedTile = nil
        graspSource = .none
    }

    private func bounceBack(tile: TileSprite) {
        switch graspSource {
        case .lane(let fam):
            if let lane = lanes[fam] {
                tile.removeFromParent()
                lane.addChild(tile)
                lane.enroll(tile)
            }
        case .stow(let idx) where idx >= 0:
            stowRow.park(tile, at: idx)
        default:
            // drop as lane
            if let lane = lanes[tile.glyph.family], lane.canAccept() {
                tile.removeFromParent()
                lane.addChild(tile)
                lane.enroll(tile)
            }
        }
    }

    private func laneUnderPoint(_ p: CGPoint) -> StagingLane? {
        for (_, lane) in lanes {
            let pLocal = convert(p, to: lane)
            if lane.localBounds.contains(pLocal) { return lane }
        }
        return nil
    }

    // MARK: - Control

    func latch(paused: Bool) { paused2 = paused }

    func relieve() {
        // player-triggered: reshuffle: move stow tiles back to lanes if possible
        for i in 0..<stowRow.slotCount {
            if let sp = stowRow.tileAt(slot: i), let lane = lanes[sp.glyph.family], lane.canAccept() {
                _ = stowRow.evacuate(sp)
                sp.removeFromParent()
                lane.addChild(sp)
                lane.enroll(sp)
                checkMelds(in: lane)
            }
        }
    }

    func purge() {
        // bomb: remove random 5 tiles from the most stressed lane
        guard let lane = lanes.values.max(by: { $0.stress < $1.stress }) else { return }
        let victims = Array(lane.residents.shuffled().prefix(5))
        lane.dismissTiles(victims)
        for sp in victims {
            dazzle(at: convert(sp.position, from: lane))
            sp.dazzleAndVanish {}
        }
        ChimeWarble.ring(.cascade)
    }

    func hush() {
        // freeze: pause spawning for 6 seconds (in the same clock as update)
        frozenUntil = lastTickStamp + 6
    }

    private func pushHud() {
        observer?.boutDidUpdate(score: ledger.score,
                                 streak: ledger.streak,
                                 streakPeak: ledger.streakPeak,
                                 pressure: stageStress())
    }

    func endRun(victory: Bool) {
        guard !finished else { return }
        finished = true
        paused2 = true
        CairnStore.totalRuns += 1
        _ = CairnStore.enshrine(ledger.score, for: mode)
        let entry = ChronicleEntry(modeTag: mode.rawValue,
                                   score: ledger.score,
                                   melds: ledger.meldCount,
                                   peakChain: ledger.streakPeak,
                                   stamp: Date())
        CairnStore.etchRun(entry)
        observer?.boutDidFinish(victory: victory, ledger: ledger)
    }
}
