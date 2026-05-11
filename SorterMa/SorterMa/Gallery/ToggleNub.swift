//
//  ToggleNub.swift
//  SorterMa
//

import UIKit

final class ToggleNub: UIView {

    private let trough = PlinthGradient(hues: [TinctureVault.cinderGrey, TinctureVault.cinderGrey])
    private let knob = UIView()
    private var leftPin: NSLayoutConstraint?
    private var rightPin: NSLayoutConstraint?

    var grip: ((Bool) -> Void)?

    var pressed: Bool = false {
        didSet { reflow(animated: true) }
    }

    init() {
        super.init(frame: .zero)
        layoutGuts()
        let tap = UITapGestureRecognizer(target: self, action: #selector(tossed))
        addGestureRecognizer(tap)
    }

    required init?(coder: NSCoder) { fatalError() }

    private func layoutGuts() {
        addSubview(trough)
        trough.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            trough.topAnchor.constraint(equalTo: topAnchor),
            trough.leadingAnchor.constraint(equalTo: leadingAnchor),
            trough.trailingAnchor.constraint(equalTo: trailingAnchor),
            trough.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        knob.backgroundColor = .white
        knob.layer.shadowColor = UIColor.black.cgColor
        knob.layer.shadowOpacity = 0.25
        knob.layer.shadowRadius = 4
        knob.layer.shadowOffset = .init(width: 0, height: 2)
        knob.translatesAutoresizingMaskIntoConstraints = false
        addSubview(knob)
        leftPin  = knob.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 4)
        rightPin = knob.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -4)
        NSLayoutConstraint.activate([
            knob.topAnchor.constraint(equalTo: topAnchor, constant: 4),
            knob.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -4),
            knob.widthAnchor.constraint(equalTo: heightAnchor, constant: -8)
        ])
        leftPin?.isActive = !pressed
        rightPin?.isActive = pressed
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        trough.layer.cornerRadius = bounds.height * 0.5
        trough.clipsToBounds = true
        knob.layer.cornerRadius = (bounds.height - 8) * 0.5
        reflow(animated: false)
    }

    @objc private func tossed() {
        pressed.toggle()
        QuiverPulse.stir(.tap)
        grip?(pressed)
    }

    private func reflow(animated: Bool) {
        leftPin?.isActive = !pressed
        rightPin?.isActive = pressed
        if pressed {
            trough.dye(with: [TinctureVault.amberFlame, TinctureVault.hibiscus])
        } else {
            trough.dye(with: [TinctureVault.cinderGrey, TinctureVault.cinderGrey])
        }
        if animated {
            UIView.animate(withDuration: 0.28, delay: 0,
                           usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5,
                           options: [.beginFromCurrentState]) {
                self.layoutIfNeeded()
            }
        }
    }
}
