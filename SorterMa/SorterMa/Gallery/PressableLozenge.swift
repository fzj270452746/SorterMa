//
//  PressableLozenge.swift
//  SorterMa
//

import UIKit

final class PressableLozenge: UIControl {

    private let plate = PlinthGradient(hues: [TinctureVault.peachBloom, TinctureVault.hibiscus])
    private let bevel = UIView()
    private let glyph = UIImageView()
    private let scribe = UILabel()
    private let chevron = UIImageView()

    var grip: (() -> Void)?

    init(title: String, glyphName: String? = nil, hues: [UIColor]? = nil, showsArrow: Bool = false) {
        super.init(frame: .zero)
        if let h = hues { plate.dye(with: h) }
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
        plate.layer.cornerRadius = HeftRuler.corner(22)
        plate.clipsToBounds = true
        plate.isUserInteractionEnabled = false
        addSubview(plate)
        plate.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            plate.topAnchor.constraint(equalTo: topAnchor),
            plate.leadingAnchor.constraint(equalTo: leadingAnchor),
            plate.trailingAnchor.constraint(equalTo: trailingAnchor),
            plate.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        bevel.backgroundColor = UIColor.white.withAlphaComponent(0.18)
        bevel.layer.cornerRadius = HeftRuler.corner(20)
        bevel.translatesAutoresizingMaskIntoConstraints = false
        bevel.isUserInteractionEnabled = false
        plate.addSubview(bevel)
        NSLayoutConstraint.activate([
            bevel.topAnchor.constraint(equalTo: plate.topAnchor, constant: 3),
            bevel.leadingAnchor.constraint(equalTo: plate.leadingAnchor, constant: 3),
            bevel.trailingAnchor.constraint(equalTo: plate.trailingAnchor, constant: -3),
            bevel.heightAnchor.constraint(equalToConstant: 16)
        ])

        scribe.textColor = .white
        scribe.textAlignment = .center
        scribe.font = GlyphScribe.heading(HeftRuler.scaled(18), heavy: true)
        scribe.adjustsFontSizeToFitWidth = true
        scribe.minimumScaleFactor = 0.6

        glyph.tintColor = .white
        glyph.contentMode = .scaleAspectFit
        chevron.tintColor = UIColor.white.withAlphaComponent(0.8)
        chevron.contentMode = .scaleAspectFit

        let stack = UIStackView(arrangedSubviews: [glyph, scribe, chevron])
        stack.axis = .horizontal
        stack.alignment = .center
        stack.spacing = 8
        stack.isUserInteractionEnabled = false
        addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 18),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -18),
            glyph.widthAnchor.constraint(lessThanOrEqualToConstant: 26),
            glyph.heightAnchor.constraint(lessThanOrEqualToConstant: 26),
            chevron.widthAnchor.constraint(equalToConstant: 14),
            chevron.heightAnchor.constraint(equalToConstant: 14)
        ])
        if glyph.image == nil { glyph.isHidden = true }

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.25
        layer.shadowRadius = 12
        layer.shadowOffset = CGSize(width: 0, height: 6)

        addTarget(self, action: #selector(spring), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: [.touchDown, .touchDragEnter])
        addTarget(self, action: #selector(restore), for: [.touchUpInside, .touchUpOutside, .touchCancel, .touchDragExit])
    }

    func updateTitle(_ text: String) { scribe.text = text }

    func paint(_ hues: [UIColor]) { plate.dye(with: hues) }

    @objc private func spring() {
        QuiverPulse.stir(.snap)
        ChimeWarble.ring(.pop)
        grip?()
    }

    @objc private func squish() {
        UIView.animate(withDuration: 0.12, delay: 0, options: [.beginFromCurrentState, .curveEaseOut]) {
            self.transform = CGAffineTransform(scaleX: 0.94, y: 0.94)
        }
    }

    @objc private func restore() {
        UIView.animate(withDuration: 0.22, delay: 0,
                       usingSpringWithDamping: 0.55, initialSpringVelocity: 0.7,
                       options: [.beginFromCurrentState]) {
            self.transform = .identity
        }
    }
}

final class CircleStud: UIControl {

    private let plate = PlinthGradient(hues: [TinctureVault.cobaltSky, TinctureVault.orchid])
    private let glyph = UIImageView()
    var grip: (() -> Void)?

    init(glyphName: String, hues: [UIColor]? = nil) {
        super.init(frame: .zero)
        if let h = hues { plate.dye(with: h) }
        glyph.image = UIImage(systemName: glyphName)
        glyph.tintColor = .white
        glyph.contentMode = .scaleAspectFit
        glyph.preferredSymbolConfiguration = .init(pointSize: 22, weight: .bold)
        addSubview(plate)
        plate.translatesAutoresizingMaskIntoConstraints = false
        plate.isUserInteractionEnabled = false
        addSubview(glyph)
        glyph.translatesAutoresizingMaskIntoConstraints = false
        glyph.isUserInteractionEnabled = false
        NSLayoutConstraint.activate([
            plate.topAnchor.constraint(equalTo: topAnchor),
            plate.leadingAnchor.constraint(equalTo: leadingAnchor),
            plate.trailingAnchor.constraint(equalTo: trailingAnchor),
            plate.bottomAnchor.constraint(equalTo: bottomAnchor),
            glyph.centerXAnchor.constraint(equalTo: centerXAnchor),
            glyph.centerYAnchor.constraint(equalTo: centerYAnchor),
            glyph.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.5),
            glyph.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.5)
        ])
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.22
        layer.shadowRadius = 10
        layer.shadowOffset = .init(width: 0, height: 4)

        addTarget(self, action: #selector(tapped), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: .touchDown)
        addTarget(self, action: #selector(restore), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        plate.layer.cornerRadius = bounds.height * 0.5
    }

    func paint(_ hues: [UIColor]) { plate.dye(with: hues) }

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
