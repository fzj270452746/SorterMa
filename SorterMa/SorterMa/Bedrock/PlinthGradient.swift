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
        host?.startPoint = diagonal ? CGPoint(x: 0.1, y: 0) : CGPoint(x: 0.5, y: 0)
        host?.endPoint   = diagonal ? CGPoint(x: 0.9, y: 1) : CGPoint(x: 0.5, y: 1)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        (layer as? CAGradientLayer)?.frame = bounds
    }
}

final class SpeckBackdrop: UIView {

    private let gridLayer = CAShapeLayer()
    private let fiberLayer = CAShapeLayer()
    private let stampLayer = CAShapeLayer()
    private let washLayer = CAGradientLayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        furnish()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func furnish() {
        backgroundColor = TinctureVault.parchment

        washLayer.colors = [
            TinctureVault.softIvory.cgColor,
            TinctureVault.parchment.cgColor,
            TinctureVault.abyssIndigo.cgColor
        ]
        washLayer.locations = [0.0, 0.55, 1.0]
        washLayer.startPoint = CGPoint(x: 0.5, y: 0)
        washLayer.endPoint = CGPoint(x: 0.5, y: 1)
        layer.addSublayer(washLayer)

        gridLayer.strokeColor = TinctureVault.fogGrey.withAlphaComponent(0.35).cgColor
        gridLayer.lineWidth = 0.6
        gridLayer.fillColor = UIColor.clear.cgColor
        layer.addSublayer(gridLayer)

        fiberLayer.strokeColor = TinctureVault.cinderGrey.withAlphaComponent(0.10).cgColor
        fiberLayer.lineWidth = 0.4
        fiberLayer.fillColor = UIColor.clear.cgColor
        layer.addSublayer(fiberLayer)

        stampLayer.strokeColor = TinctureVault.hibiscus.withAlphaComponent(0.55).cgColor
        stampLayer.fillColor = UIColor.clear.cgColor
        stampLayer.lineWidth = 2.4
        layer.addSublayer(stampLayer)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        washLayer.frame = bounds

        let gridPath = UIBezierPath()
        let step: CGFloat = 28
        var x: CGFloat = 0
        while x <= bounds.width {
            gridPath.move(to: CGPoint(x: x, y: 0))
            gridPath.addLine(to: CGPoint(x: x, y: bounds.height))
            x += step
        }
        var y: CGFloat = 0
        while y <= bounds.height {
            gridPath.move(to: CGPoint(x: 0, y: y))
            gridPath.addLine(to: CGPoint(x: bounds.width, y: y))
            y += step
        }
        gridLayer.path = gridPath.cgPath

        let fiberPath = UIBezierPath()
        for _ in 0..<28 {
            let sx = CGFloat.random(in: 0...bounds.width)
            let sy = CGFloat.random(in: 0...bounds.height)
            let len = CGFloat.random(in: 18...64)
            let isHor = Bool.random()
            fiberPath.move(to: CGPoint(x: sx, y: sy))
            if isHor {
                fiberPath.addLine(to: CGPoint(x: sx + len, y: sy + CGFloat.random(in: -1...1)))
            } else {
                fiberPath.addLine(to: CGPoint(x: sx + CGFloat.random(in: -1...1), y: sy + len))
            }
        }
        fiberLayer.path = fiberPath.cgPath

        let stampSize: CGFloat = min(bounds.width, bounds.height) * 0.28
        let stampOrigin = CGPoint(x: bounds.width - stampSize - 22,
                                  y: bounds.height * 0.16)
        let stampRect = CGRect(origin: stampOrigin,
                               size: CGSize(width: stampSize, height: stampSize))
        let stampPath = UIBezierPath()
        stampPath.append(UIBezierPath(rect: stampRect))
        let inner = stampRect.insetBy(dx: stampSize * 0.14, dy: stampSize * 0.14)
        let third = inner.height / 3
        for i in 0...3 {
            stampPath.move(to: CGPoint(x: inner.minX, y: inner.minY + CGFloat(i) * third))
            stampPath.addLine(to: CGPoint(x: inner.maxX, y: inner.minY + CGFloat(i) * third))
        }
        stampLayer.path = stampPath.cgPath

        CATransaction.commit()
    }
}
