//
//  PlinthGradient.swift
//  SorterMa
//

import UIKit

final class PlinthGradient: UIView {

    private let gradientSkin = CAGradientLayer()
    private var hueBasket: [UIColor] = []
    private var waypoints: [NSNumber] = [0, 1]

    override class var layerClass: AnyClass { CAGradientLayer.self }

    init(hues: [UIColor], pivots: [NSNumber]? = nil, diagonal: Bool = true) {
        super.init(frame: .zero)
        layer.addSublayer(gradientSkin)
        dye(with: hues, pivots: pivots, diagonal: diagonal)
    }

    required init?(coder: NSCoder) { fatalError() }

    func dye(with hues: [UIColor], pivots: [NSNumber]? = nil, diagonal: Bool = true) {
        hueBasket = hues
        waypoints = pivots ?? hues.enumerated().map { i, _ in
            NSNumber(value: Double(i) / Double(max(hues.count - 1, 1)))
        }
        let host = layer as? CAGradientLayer
        host?.colors = hues.map { $0.cgColor }
        host?.locations = waypoints
        host?.startPoint = diagonal ? CGPoint(x: 0, y: 0) : CGPoint(x: 0.5, y: 0)
        host?.endPoint   = diagonal ? CGPoint(x: 1, y: 1) : CGPoint(x: 0.5, y: 1)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        (layer as? CAGradientLayer)?.frame = bounds
    }
}

final class SpeckBackdrop: UIView {

    override class var layerClass: AnyClass { CAGradientLayer.self }

    private let auroraLayer = CAGradientLayer()
    private var beadLayers: [CAShapeLayer] = []

    override init(frame: CGRect) {
        super.init(frame: frame)
        furnish()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func furnish() {
        let host = layer as? CAGradientLayer
        host?.colors = [
            TinctureVault.voidBlack.cgColor,
            TinctureVault.abyssIndigo.cgColor,
            TinctureVault.duskPlum.cgColor
        ]
        host?.startPoint = .init(x: 0, y: 0)
        host?.endPoint = .init(x: 1, y: 1)

        auroraLayer.colors = [
            TinctureVault.orchid.withAlphaComponent(0.35).cgColor,
            UIColor.clear.cgColor
        ]
        auroraLayer.type = .radial
        auroraLayer.startPoint = .init(x: 0.5, y: 0.5)
        auroraLayer.endPoint = .init(x: 1, y: 1)
        layer.addSublayer(auroraLayer)

        for _ in 0..<16 {
            let bead = CAShapeLayer()
            bead.fillColor = UIColor.white.withAlphaComponent(CGFloat.random(in: 0.12...0.35)).cgColor
            layer.addSublayer(bead)
            beadLayers.append(bead)
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        (layer as? CAGradientLayer)?.frame = bounds
        auroraLayer.frame = CGRect(x: bounds.width * 0.15,
                                   y: bounds.height * 0.1,
                                   width: bounds.width * 0.7,
                                   height: bounds.width * 0.7)
        for bead in beadLayers {
            let r = CGFloat.random(in: 1.2...3.5)
            let x = CGFloat.random(in: 0...bounds.width)
            let y = CGFloat.random(in: 0...bounds.height)
            bead.path = UIBezierPath(ovalIn: CGRect(x: x, y: y, width: r, height: r)).cgPath
        }
        CATransaction.commit()
    }
}
