//
//  TallyMeter.swift
//  SorterMa
//

import UIKit

final class TallyMeter: UIView {

    private let trough = UIView()
    private let bead = UIView()
    private let segmentLayer = CAShapeLayer()
    private var beadWidth: NSLayoutConstraint?

    var ratio: CGFloat = 0 {
        didSet { reflow() }
    }

    init() {
        super.init(frame: .zero)
        layoutGuts()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func layoutGuts() {
        trough.backgroundColor = TinctureVault.parchment
        trough.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.45).cgColor
        trough.layer.borderWidth = 0.6
        trough.layer.cornerRadius = 1
        trough.translatesAutoresizingMaskIntoConstraints = false
        addSubview(trough)
        NSLayoutConstraint.activate([
            trough.topAnchor.constraint(equalTo: topAnchor),
            trough.leadingAnchor.constraint(equalTo: leadingAnchor),
            trough.trailingAnchor.constraint(equalTo: trailingAnchor),
            trough.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        bead.backgroundColor = TinctureVault.tranquilTeal
        bead.translatesAutoresizingMaskIntoConstraints = false
        trough.addSubview(bead)
        let w = bead.widthAnchor.constraint(equalToConstant: 0)
        beadWidth = w
        NSLayoutConstraint.activate([
            bead.leadingAnchor.constraint(equalTo: trough.leadingAnchor),
            bead.topAnchor.constraint(equalTo: trough.topAnchor),
            bead.bottomAnchor.constraint(equalTo: trough.bottomAnchor),
            w
        ])

        segmentLayer.strokeColor = TinctureVault.parchment.cgColor
        segmentLayer.lineWidth = 1
        layer.addSublayer(segmentLayer)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        reflow()
        let segs: Int = 8
        let path = UIBezierPath()
        for i in 1..<segs {
            let x = bounds.width * CGFloat(i) / CGFloat(segs)
            path.move(to: CGPoint(x: x, y: 0))
            path.addLine(to: CGPoint(x: x, y: bounds.height))
        }
        segmentLayer.path = path.cgPath
        segmentLayer.frame = bounds
    }

    private func reflow() {
        let trim = max(0, min(1, ratio))
        beadWidth?.constant = bounds.width * trim
        if trim < 0.5 {
            bead.backgroundColor = TinctureVault.tranquilTeal
        } else if trim < 0.8 {
            bead.backgroundColor = TinctureVault.amberFlame
        } else {
            bead.backgroundColor = TinctureVault.perilCrimson
        }
    }
}
