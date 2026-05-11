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
        let cornerRadius: CGFloat = max(8, size.width * 0.18)
        let plate = SKShapeNode(rectOf: size, cornerRadius: cornerRadius)
        plate.fillColor = familyTint().withAlphaComponent(0.95)
        plate.strokeColor = UIColor.white.withAlphaComponent(0.7)
        plate.lineWidth = 1.4
        plate.zPosition = 0
        addChild(plate)
        chassis.path = plate.path
        chassis.fillColor = UIColor.white.withAlphaComponent(0.92)
        chassis.strokeColor = .clear
        chassis.zPosition = 1
        chassis.position = .zero
        chassis.setScale(0.92)
        addChild(chassis)

        tilePic.texture = SKTexture(imageNamed: glyph.assetName)
        tilePic.size = CGSize(width: size.width * 0.78, height: size.height * 0.78)
        tilePic.zPosition = 2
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
            chassis.fillColor = TinctureVault.mangoGlow
            tintShine(TinctureVault.amberFlame, pulse: true)
        case .frosty:
            tintShine(TinctureVault.aquaFlare, pulse: false)
            chassis.fillColor = TinctureVault.aquaFlare.withAlphaComponent(0.35)
        case .spark:
            tintShine(TinctureVault.perilCrimson, pulse: true)
        case .magnet:
            tintShine(TinctureVault.orchid, pulse: true)
        case .lockjaw:
            chassis.fillColor = TinctureVault.cinderGrey
            tilePic.alpha = 0.55
            tintShine(TinctureVault.cinderGrey, pulse: false)
        }
    }

    private func tintShine(_ hue: UIColor, pulse: Bool) {
        auraGlow.fillColor = hue.withAlphaComponent(0.32)
        auraGlow.glowWidth = 8
        if pulse {
            let bigger = SKAction.scale(to: 1.18, duration: 0.6)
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
