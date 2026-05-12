//
//  TileSprite.swift
//  SorterMa
//

import SpriteKit

final class TileSprite: SKNode {

    let glyph: TileGlyph
    private let tilePic = SKSpriteNode()
    private let chassis = SKShapeNode()
    private let auraGlow = SKShapeNode()
    private var fizz: SKEmitterNode?

    private(set) var docked: Bool = false
    var lockedFast: Bool = false
    var dimensions: CGSize = .zero

    init(glyph: TileGlyph, size: CGSize) {
        self.glyph = glyph
        super.init()
        self.dimensions = size
        forge(size: size)
    }

    required init?(coder aDecoder: NSCoder) { fatalError() }

    private func forge(size: CGSize) {
        let cornerRadius: CGFloat = max(3, size.width * 0.08)
        let plate = SKShapeNode(rectOf: size, cornerRadius: cornerRadius)
        plate.fillColor = TinctureVault.softIvory
        plate.strokeColor = TinctureVault.velvetNight
        plate.lineWidth = 1.2
        plate.zPosition = 0
        addChild(plate)

        let bandHeight: CGFloat = max(3, size.height * 0.14)
        let band = SKShapeNode(rectOf: CGSize(width: size.width - 4, height: bandHeight))
        band.fillColor = familyTint()
        band.strokeColor = .clear
        band.position = CGPoint(x: 0, y: size.height / 2 - bandHeight / 2 - 2)
        band.zPosition = 0.5
        addChild(band)

        chassis.path = plate.path
        chassis.fillColor = .clear
        chassis.strokeColor = .clear
        chassis.zPosition = 1
        chassis.position = .zero
        chassis.setScale(1.0)
        addChild(chassis)

        tilePic.texture = SKTexture(imageNamed: glyph.assetName)
        tilePic.size = CGSize(width: size.width * 0.7, height: size.height * 0.7)
        tilePic.zPosition = 2
        tilePic.position = CGPoint(x: 0, y: -bandHeight / 2)
        addChild(tilePic)

        auraGlow.path = plate.path
        auraGlow.strokeColor = .clear
        auraGlow.fillColor = .clear
        auraGlow.zPosition = -1
        addChild(auraGlow)

        decorateFlair()
    }

    private func familyTint() -> UIColor {
        switch glyph.family {
        case .character: return TinctureVault.suitChar
        case .dot:       return TinctureVault.suitDots
        case .bamboo:    return TinctureVault.suitTiao
        }
    }

    private func decorateFlair() {
        switch glyph.flair {
        case .mundane: break
        case .golden:
            tintShine(TinctureVault.amberFlame, pulse: true)
        case .frosty:
            tintShine(TinctureVault.aquaFlare, pulse: false)
        case .spark:
            tintShine(TinctureVault.perilCrimson, pulse: true)
        case .magnet:
            tintShine(TinctureVault.orchid, pulse: true)
        case .lockjaw:
            tilePic.alpha = 0.45
            tintShine(TinctureVault.cinderGrey, pulse: false)
        }
    }

    private func tintShine(_ hue: UIColor, pulse: Bool) {
        auraGlow.fillColor = hue.withAlphaComponent(0.18)
        auraGlow.strokeColor = hue
        auraGlow.lineWidth = 1.5
        auraGlow.glowWidth = 4
        if pulse {
            let bigger = SKAction.scale(to: 1.12, duration: 0.6)
            bigger.timingMode = .easeInEaseOut
            let smaller = SKAction.scale(to: 1.0, duration: 0.6)
            smaller.timingMode = .easeInEaseOut
            auraGlow.run(SKAction.repeatForever(SKAction.sequence([bigger, smaller])))
        }
    }

    func dock(at point: CGPoint, animated: Bool, then: (() -> Void)? = nil) {
        docked = true
        if animated {
            let move = SKAction.move(to: point, duration: 0.18)
            move.timingMode = .easeOut
            run(SKAction.sequence([move, SKAction.run { then?() }]))
        } else {
            position = point
            then?()
        }
    }

    func loosen() { docked = false }

    func dazzleAndVanish(then: @escaping () -> Void) {
        let scale = SKAction.scale(to: 1.4, duration: 0.16)
        let fade = SKAction.fadeOut(withDuration: 0.18)
        let group = SKAction.group([scale, fade])
        run(SKAction.sequence([group, SKAction.removeFromParent(), SKAction.run(then)]))
    }
}
