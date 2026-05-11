//
//  TallyMeter.swift
//  SorterMa
//

import UIKit

final class TallyMeter: UIView {

    private let trough = UIView()
    private let bead = PlinthGradient(hues: [TinctureVault.limeZest, TinctureVault.aquaFlare])
    private let frostShine = UIView()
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
        trough.backgroundColor = UIColor.white.withAlphaComponent(0.16)
        trough.translatesAutoresizingMaskIntoConstraints = false
        addSubview(trough)
        NSLayoutConstraint.activate([
            trough.topAnchor.constraint(equalTo: topAnchor),
            trough.leadingAnchor.constraint(equalTo: leadingAnchor),
            trough.trailingAnchor.constraint(equalTo: trailingAnchor),
            trough.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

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

        frostShine.backgroundColor = UIColor.white.withAlphaComponent(0.35)
        frostShine.translatesAutoresizingMaskIntoConstraints = false
        bead.addSubview(frostShine)
        NSLayoutConstraint.activate([
            frostShine.topAnchor.constraint(equalTo: bead.topAnchor, constant: 2),
            frostShine.leadingAnchor.constraint(equalTo: bead.leadingAnchor, constant: 4),
            frostShine.trailingAnchor.constraint(equalTo: bead.trailingAnchor, constant: -4),
            frostShine.heightAnchor.constraint(equalToConstant: 3)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let r = bounds.height * 0.5
        trough.layer.cornerRadius = r
        trough.clipsToBounds = true
        bead.layer.cornerRadius = r
        frostShine.layer.cornerRadius = 1.5
        reflow()
    }

    private func reflow() {
        let trim = max(0, min(1, ratio))
        beadWidth?.constant = bounds.width * trim
        if trim < 0.5 {
            bead.dye(with: [TinctureVault.tranquilTeal, TinctureVault.aquaFlare])
        } else if trim < 0.8 {
            bead.dye(with: [TinctureVault.mangoGlow, TinctureVault.amberFlame])
        } else {
            bead.dye(with: [TinctureVault.amberFlame, TinctureVault.perilCrimson])
        }
    }
}
