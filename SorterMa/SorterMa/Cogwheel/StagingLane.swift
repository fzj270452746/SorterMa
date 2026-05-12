//
//  StagingLane.swift
//  SorterMa
//

import SpriteKit

final class StagingLane: SKNode {

    let family: TileFamily
    let capacity: Int
    let visibleCap: Int
    private(set) var residents: [TileSprite] = []

    let lanePane = SKShapeNode()
    let nameTag = SKLabelNode(fontNamed: "AvenirNext-Heavy")
    let countTag = SKLabelNode(fontNamed: "AvenirNext-Heavy")
    private let perilGlow = SKShapeNode()
    private let dimensions: CGSize
    private let cellSize: CGSize

    var localBounds: CGRect {
        CGRect(x: -dimensions.width / 2,
               y: -dimensions.height / 2,
               width: dimensions.width,
               height: dimensions.height)
    }

    init(family: TileFamily, capacity: Int, visibleCap: Int? = nil, size: CGSize, cellSize: CGSize) {
        self.family = family
        self.capacity = capacity
        self.visibleCap = visibleCap ?? capacity
        self.dimensions = size
        self.cellSize = cellSize
        super.init()
        forge()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func forge() {
        let radius: CGFloat = 4
        let pane = SKShapeNode(rectOf: dimensions, cornerRadius: radius)
        pane.fillColor = TinctureVault.softIvory
        pane.strokeColor = familyHue()
        pane.lineWidth = 1.2
        pane.zPosition = 0
        addChild(pane)
        lanePane.path = pane.path
        lanePane.zPosition = 0

        let topBand = SKShapeNode(rectOf: CGSize(width: dimensions.width, height: 6))
        topBand.fillColor = familyHue()
        topBand.strokeColor = .clear
        topBand.position = CGPoint(x: 0, y: dimensions.height / 2 - 3)
        topBand.zPosition = 0.5
        addChild(topBand)

        perilGlow.path = pane.path
        perilGlow.fillColor = .clear
        perilGlow.strokeColor = TinctureVault.perilCrimson
        perilGlow.lineWidth = 2.2
        perilGlow.glowWidth = 4
        perilGlow.alpha = 0
        perilGlow.zPosition = 1
        addChild(perilGlow)

        let kanjiNode = SKLabelNode(fontNamed: "Georgia-Bold")
        kanjiNode.text = family.kanji
        kanjiNode.fontSize = 13
        kanjiNode.fontColor = .white
        kanjiNode.horizontalAlignmentMode = .left
        kanjiNode.verticalAlignmentMode = .center
        kanjiNode.position = CGPoint(x: -dimensions.width / 2 + 10,
                                     y: dimensions.height / 2 - 3)
        kanjiNode.zPosition = 0.6
        addChild(kanjiNode)

        nameTag.text = family.lexeme.uppercased()
        nameTag.fontSize = 11
        nameTag.fontColor = TinctureVault.velvetNight
        nameTag.horizontalAlignmentMode = .left
        nameTag.position = CGPoint(x: -dimensions.width / 2 + 30,
                                   y: dimensions.height / 2 - 22)
        addChild(nameTag)

        countTag.text = "0/\(capacity)"
        countTag.fontSize = 11
        countTag.fontColor = TinctureVault.cinderGrey
        countTag.horizontalAlignmentMode = .right
        countTag.position = CGPoint(x: dimensions.width / 2 - 12,
                                    y: dimensions.height / 2 - 22)
        addChild(countTag)
    }

    private func familyHue() -> UIColor {
        switch family {
        case .character: return TinctureVault.suitChar
        case .dot:       return TinctureVault.suitDots
        case .bamboo:    return TinctureVault.suitTiao
        }
    }

    func canAccept() -> Bool { residents.count < capacity }

    func loadHome(for sprite: TileSprite) -> CGPoint {
        let perRow = max(1, Int(dimensions.width / (cellSize.width + 8)))
        let idx = residents.count
        let row = idx / perRow
        let col = idx % perRow
        let startX = -dimensions.width / 2 + cellSize.width / 2 + 12
        let startY = dimensions.height / 2 - cellSize.height / 2 - 36
        let x = startX + CGFloat(col) * (cellSize.width + 8)
        let y = startY - CGFloat(row) * (cellSize.height + 6)
        return CGPoint(x: x, y: y)
    }

    func enroll(_ sprite: TileSprite) {
        residents.append(sprite)
        if sprite.parent !== self {
            sprite.removeFromParent()
            addChild(sprite)
        }
        sprite.zPosition = 5
        rearrange(animated: true)
        polishCount()
    }

    func dismiss(_ sprite: TileSprite) {
        residents.removeAll { $0 === sprite }
        rearrange(animated: true)
        polishCount()
    }

    func dismissTiles(_ list: [TileSprite]) {
        residents.removeAll { sp in list.contains { $0 === sp } }
        rearrange(animated: true)
        polishCount()
    }

    func rearrange(animated: Bool) {
        sortInside()
        let perRow = max(1, Int(dimensions.width / (cellSize.width + 8)))
        let maxVisibleRows = max(1, visibleCap / perRow)
        let startX = -dimensions.width / 2 + cellSize.width / 2 + 12
        let startY = dimensions.height / 2 - cellSize.height / 2 - 36
        for (idx, sp) in residents.enumerated() {
            let row = idx / perRow
            let col = idx % perRow
            let x = startX + CGFloat(col) * (cellSize.width + 8)
            let y = startY - CGFloat(row) * (cellSize.height + 6)
            let target = CGPoint(x: x, y: y)
            let visible = row < maxVisibleRows
            sp.isHidden = !visible
            sp.lockedFast = !visible
            if animated {
                let move = SKAction.move(to: target, duration: 0.22)
                move.timingMode = .easeOut
                sp.run(move)
            } else {
                sp.position = target
            }
        }
    }

    private func sortInside() {
        residents.sort { (a, b) -> Bool in
            if a.glyph.family.rawValue != b.glyph.family.rawValue {
                return a.glyph.family.rawValue < b.glyph.family.rawValue
            }
            if a.glyph.pip != b.glyph.pip {
                return a.glyph.pip < b.glyph.pip
            }
            return a.glyph.flair.rawValue < b.glyph.flair.rawValue
        }
    }

    private func polishCount() {
        countTag.text = "\(residents.count)/\(capacity)"
        let load = CGFloat(residents.count) / CGFloat(capacity)
        if load >= 0.85 {
            perilGlow.removeAllActions()
            perilGlow.alpha = 0.0
            let blink = SKAction.sequence([
                SKAction.fadeAlpha(to: 0.85, duration: 0.4),
                SKAction.fadeAlpha(to: 0.0, duration: 0.4)
            ])
            perilGlow.run(SKAction.repeatForever(blink))
        } else {
            perilGlow.removeAllActions()
            perilGlow.alpha = 0
        }
    }

    var stress: CGFloat {
        CGFloat(residents.count) / CGFloat(capacity)
    }
}
