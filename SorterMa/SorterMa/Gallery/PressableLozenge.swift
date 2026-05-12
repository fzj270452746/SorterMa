//
//  PressableLozenge.swift
//  SorterMa
//

import UIKit

final class PressableLozenge: UIControl {

    private let canvas = UIView()
    private let leftStripe = UIView()
    private let glyph = UIImageView()
    private let scribe = UILabel()
    private let chevron = UIImageView()
    private var accent: UIColor = TinctureVault.hibiscus

    var grip: (() -> Void)?

    init(title: String, glyphName: String? = nil, hues: [UIColor]? = nil, showsArrow: Bool = false) {
        super.init(frame: .zero)
        if let h = hues?.first { accent = h }
        scribe.text = title
        if let g = glyphName {
            glyph.image = UIImage(systemName: g)
        }
        chevron.isHidden = !showsArrow
        chevron.image = UIImage(systemName: "chevron.right")
        assemble()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func assemble() {
        canvas.backgroundColor = TinctureVault.softIvory
        canvas.layer.cornerRadius = 4
        canvas.layer.borderColor = accent.cgColor
        canvas.layer.borderWidth = 1.4
        canvas.layer.masksToBounds = true
        canvas.translatesAutoresizingMaskIntoConstraints = false
        canvas.isUserInteractionEnabled = false
        addSubview(canvas)

        leftStripe.backgroundColor = accent
        leftStripe.translatesAutoresizingMaskIntoConstraints = false
        leftStripe.isUserInteractionEnabled = false
        canvas.addSubview(leftStripe)

        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: topAnchor),
            canvas.leadingAnchor.constraint(equalTo: leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: bottomAnchor),

            leftStripe.topAnchor.constraint(equalTo: canvas.topAnchor),
            leftStripe.leadingAnchor.constraint(equalTo: canvas.leadingAnchor),
            leftStripe.bottomAnchor.constraint(equalTo: canvas.bottomAnchor),
            leftStripe.widthAnchor.constraint(equalToConstant: 5)
        ])

        scribe.textColor = TinctureVault.velvetNight
        scribe.textAlignment = .center
        scribe.font = GlyphScribe.heading(HeftRuler.scaled(16), heavy: true)
        scribe.adjustsFontSizeToFitWidth = true
        scribe.minimumScaleFactor = 0.6

        glyph.tintColor = accent
        glyph.contentMode = .scaleAspectFit
        chevron.tintColor = TinctureVault.cinderGrey
        chevron.contentMode = .scaleAspectFit

        let stack = UIStackView(arrangedSubviews: [glyph, scribe, chevron])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 8
        stack.isUserInteractionEnabled = false
        canvas.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: canvas.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: leftStripe.trailingAnchor, constant: 12),
            stack.trailingAnchor.constraint(equalTo: canvas.trailingAnchor, constant: -14),
            glyph.widthAnchor.constraint(lessThanOrEqualToConstant: 22),
            glyph.heightAnchor.constraint(lessThanOrEqualToConstant: 22),
            chevron.widthAnchor.constraint(equalToConstant: 12),
            chevron.heightAnchor.constraint(equalToConstant: 12)
        ])
        if glyph.image == nil { glyph.isHidden = true }

        addTarget(self, action: #selector(spring), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: [.touchDown, .touchDragEnter])
        addTarget(self, action: #selector(restore), for: [.touchUpInside, .touchUpOutside, .touchCancel, .touchDragExit])
    }

    func updateTitle(_ text: String) { scribe.text = text }

    func paint(_ hues: [UIColor]) {
        accent = hues.first ?? TinctureVault.hibiscus
        canvas.layer.borderColor = accent.cgColor
        leftStripe.backgroundColor = accent
        glyph.tintColor = accent
    }

    @objc private func spring() {
        QuiverPulse.stir(.snap)
        ChimeWarble.ring(.pop)
        grip?()
    }

    @objc private func squish() {
        UIView.animate(withDuration: 0.12, delay: 0, options: [.beginFromCurrentState, .curveEaseOut]) {
            self.transform = CGAffineTransform(scaleX: 0.97, y: 0.97)
            self.canvas.backgroundColor = TinctureVault.parchment
        }
    }

    @objc private func restore() {
        UIView.animate(withDuration: 0.22, delay: 0,
                       usingSpringWithDamping: 0.55, initialSpringVelocity: 0.7,
                       options: [.beginFromCurrentState]) {
            self.transform = .identity
            self.canvas.backgroundColor = TinctureVault.softIvory
        }
    }
}

final class CircleStud: UIControl {

    private let canvas = UIView()
    private let glyph = UIImageView()
    private var accent: UIColor = TinctureVault.hibiscus
    var grip: (() -> Void)?

    init(glyphName: String, hues: [UIColor]? = nil) {
        super.init(frame: .zero)
        if let h = hues?.first { accent = h }
        glyph.image = UIImage(systemName: glyphName)
        glyph.tintColor = .white
        glyph.contentMode = .scaleAspectFit
        glyph.preferredSymbolConfiguration = .init(pointSize: 20, weight: .bold)

        canvas.backgroundColor = accent
        canvas.layer.cornerRadius = 3
        canvas.layer.borderColor = TinctureVault.velvetNight.withAlphaComponent(0.65).cgColor
        canvas.layer.borderWidth = 1
        canvas.translatesAutoresizingMaskIntoConstraints = false
        canvas.isUserInteractionEnabled = false
        addSubview(canvas)

        glyph.translatesAutoresizingMaskIntoConstraints = false
        glyph.isUserInteractionEnabled = false
        canvas.addSubview(glyph)

        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: topAnchor),
            canvas.leadingAnchor.constraint(equalTo: leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: bottomAnchor),
            glyph.centerXAnchor.constraint(equalTo: canvas.centerXAnchor),
            glyph.centerYAnchor.constraint(equalTo: canvas.centerYAnchor),
            glyph.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.55),
            glyph.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.55)
        ])

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.18
        layer.shadowRadius = 5
        layer.shadowOffset = .init(width: 0, height: 2)

        addTarget(self, action: #selector(tapped), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: .touchDown)
        addTarget(self, action: #selector(restore), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    required init?(coder: NSCoder) { fatalError() }

    func paint(_ hues: [UIColor]) {
        accent = hues.first ?? TinctureVault.hibiscus
        canvas.backgroundColor = accent
    }

    func swapGlyph(_ name: String) { glyph.image = UIImage(systemName: name) }

    @objc private func tapped() {
        QuiverPulse.stir(.tap)
        ChimeWarble.ring(.pop)
        grip?()
    }

    @objc private func squish() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }
    }

    @objc private func restore() {
        UIView.animate(withDuration: 0.22, delay: 0,
                       usingSpringWithDamping: 0.5, initialSpringVelocity: 0.6,
                       options: [.beginFromCurrentState]) {
            self.transform = .identity
        }
    }
}
