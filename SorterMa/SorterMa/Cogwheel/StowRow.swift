//
//  StowRow.swift
//  SorterMa
//

import SpriteKit

final class StowRow: SKNode {

    let slotCount: Int
    private let dimensions: CGSize
    private let cellSize: CGSize
    private(set) var stash: [TileSprite?]

    var localBounds: CGRect {
        CGRect(x: -dimensions.width / 2,
               y: -dimensions.height / 2,
               width: dimensions.width,
               height: dimensions.height)
    }

    private let backTrim = SKShapeNode()
    private var slotBoxes: [SKShapeNode] = []

    init(slotCount: Int, size: CGSize, cellSize: CGSize) {
        self.slotCount = slotCount
        self.dimensions = size
        self.cellSize = cellSize
        self.stash = Array(repeating: nil, count: slotCount)
        super.init()
        forge()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func forge() {
        let pane = SKShapeNode(rectOf: dimensions, cornerRadius: 18)
        pane.fillColor = TinctureVault.velvetNight.withAlphaComponent(0.55)
        pane.strokeColor = TinctureVault.orchid.withAlphaComponent(0.5)
        pane.lineWidth = 1.4
        addChild(pane)

        let title = SKLabelNode(fontNamed: "AvenirNext-Heavy")
        title.text = "STOW CARDS"
        title.fontSize = 11
        title.fontColor = UIColor.white.withAlphaComponent(0.72)
        title.position = CGPoint(x: -dimensions.width / 2 + 14, y: dimensions.height / 2 - 16)
        title.horizontalAlignmentMode = .left
        addChild(title)

        let pitch = (dimensions.width - 24) / CGFloat(slotCount)
        let baseX = -dimensions.width / 2 + pitch / 2 + 12
        for i in 0..<slotCount {
            let slot = SKShapeNode(rectOf: cellSize, cornerRadius: 12)
            slot.fillColor = UIColor.white.withAlphaComponent(0.06)
            slot.strokeColor = UIColor.white.withAlphaComponent(0.25)
            slot.lineWidth = 1
            slot.position = CGPoint(x: baseX + CGFloat(i) * pitch, y: -6)
            addChild(slot)
            slotBoxes.append(slot)
        }
        backTrim.path = pane.path
    }

    func slotPosition(at idx: Int) -> CGPoint {
        slotBoxes[idx].position
    }

    func nearestEmptyIndex(to point: CGPoint) -> Int? {
        var bestIdx: Int?
        var bestDist = CGFloat.greatestFiniteMagnitude
        for i in 0..<slotCount where stash[i] == nil {
            let d = hypot(slotBoxes[i].position.x - point.x,
                          slotBoxes[i].position.y - point.y)
            if d < bestDist { bestDist = d; bestIdx = i }
        }
        return bestIdx
    }

    func nearestOccupiedIndex(to point: CGPoint) -> Int? {
        var bestIdx: Int?
        var bestDist = CGFloat.greatestFiniteMagnitude
        for i in 0..<slotCount where stash[i] != nil {
            let d = hypot(slotBoxes[i].position.x - point.x,
                          slotBoxes[i].position.y - point.y)
            if d < bestDist { bestDist = d; bestIdx = i }
        }
        return bestIdx
    }

    func park(_ sprite: TileSprite, at idx: Int) {
        evacuate(sprite)
        stash[idx] = sprite
        if sprite.parent !== self {
            sprite.removeFromParent()
            addChild(sprite)
        }
        sprite.zPosition = 5
        sprite.dock(at: slotBoxes[idx].position, animated: true)
    }

    @discardableResult
    func evacuate(_ sprite: TileSprite) -> Int? {
        for i in 0..<slotCount where stash[i] === sprite {
            stash[i] = nil
            return i
        }
        return nil
    }

    func evictTiles(_ list: [TileSprite]) {
        for i in 0..<slotCount {
            if let sp = stash[i], list.contains(where: { $0 === sp }) {
                stash[i] = nil
            }
        }
    }

    func tileAt(slot idx: Int) -> TileSprite? { stash[idx] }

    func tileAt(point: CGPoint) -> TileSprite? {
        for i in 0..<slotCount {
            let bounds = CGRect(x: slotBoxes[i].position.x - cellSize.width / 2,
                                y: slotBoxes[i].position.y - cellSize.height / 2,
                                width: cellSize.width, height: cellSize.height)
            if bounds.contains(point), let sp = stash[i] { return sp }
        }
        return nil
    }

    var occupied: Int { stash.compactMap { $0 }.count }
    var stress: CGFloat { CGFloat(occupied) / CGFloat(slotCount) }

    func emptyIndices() -> [Int] {
        (0..<slotCount).filter { stash[$0] == nil }
    }
}
