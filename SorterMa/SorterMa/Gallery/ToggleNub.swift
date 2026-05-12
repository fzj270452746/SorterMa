//
//  ToggleNub.swift
//  SorterMa
//

import UIKit

final class ToggleNub: UIView {

    private let trough = UIView()
    private let knob = UIView()
    private let onMark = UILabel()
    private let offMark = UILabel()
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
        trough.backgroundColor = TinctureVault.parchment
        trough.layer.borderColor = TinctureVault.cinderGrey.cgColor
        trough.layer.borderWidth = 1
        trough.layer.cornerRadius = 3
        trough.translatesAutoresizingMaskIntoConstraints = false
        addSubview(trough)
        NSLayoutConstraint.activate([
            trough.topAnchor.constraint(equalTo: topAnchor),
            trough.leadingAnchor.constraint(equalTo: leadingAnchor),
            trough.trailingAnchor.constraint(equalTo: trailingAnchor),
            trough.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        offMark.text = "OFF"
        offMark.textColor = TinctureVault.cinderGrey
        offMark.font = GlyphScribe.heading(9, heavy: true)
        offMark.translatesAutoresizingMaskIntoConstraints = false
        trough.addSubview(offMark)

        onMark.text = "ON"
        onMark.textColor = TinctureVault.cinderGrey
        onMark.font = GlyphScribe.heading(9, heavy: true)
        onMark.translatesAutoresizingMaskIntoConstraints = false
        trough.addSubview(onMark)

        NSLayoutConstraint.activate([
            onMark.leadingAnchor.constraint(equalTo: trough.leadingAnchor, constant: 6),
            onMark.centerYAnchor.constraint(equalTo: trough.centerYAnchor),
            offMark.trailingAnchor.constraint(equalTo: trough.trailingAnchor, constant: -6),
            offMark.centerYAnchor.constraint(equalTo: trough.centerYAnchor)
        ])

        knob.backgroundColor = TinctureVault.hibiscus
        knob.translatesAutoresizingMaskIntoConstraints = false
        trough.addSubview(knob)
        leftPin  = knob.leadingAnchor.constraint(equalTo: trough.leadingAnchor, constant: 2)
        rightPin = knob.trailingAnchor.constraint(equalTo: trough.trailingAnchor, constant: -2)
        NSLayoutConstraint.activate([
            knob.topAnchor.constraint(equalTo: trough.topAnchor, constant: 2),
            knob.bottomAnchor.constraint(equalTo: trough.bottomAnchor, constant: -2),
            knob.widthAnchor.constraint(equalTo: trough.widthAnchor, multiplier: 0.5, constant: -2)
        ])
        leftPin?.isActive = pressed
        rightPin?.isActive = !pressed
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        knob.layer.cornerRadius = 2
        reflow(animated: false)
    }

    @objc private func tossed() {
        pressed.toggle()
        QuiverPulse.stir(.tap)
        grip?(pressed)
    }

    private func reflow(animated: Bool) {
        leftPin?.isActive = pressed
        rightPin?.isActive = !pressed
        knob.backgroundColor = pressed ? TinctureVault.hibiscus : TinctureVault.fogGrey
        if animated {
            UIView.animate(withDuration: 0.24, delay: 0,
                           usingSpringWithDamping: 0.75, initialSpringVelocity: 0.5,
                           options: [.beginFromCurrentState]) {
                self.layoutIfNeeded()
            }
        }
    }
}
