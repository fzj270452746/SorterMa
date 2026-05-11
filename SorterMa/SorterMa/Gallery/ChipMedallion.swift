//
//  ChipMedallion.swift
//  SorterMa
//

import UIKit

final class ChipMedallion: UIView {

    private let backplate = PlinthGradient(hues: [TinctureVault.duskPlum, TinctureVault.abyssIndigo])
    private let glyph = UIImageView()
    private let captionTag = UILabel()
    private let valueText = UILabel()

    init(emblem: String, caption: String) {
        super.init(frame: .zero)
        glyph.image = UIImage(systemName: emblem)
        glyph.tintColor = .white
        glyph.contentMode = .scaleAspectFit
        glyph.preferredSymbolConfiguration = .init(pointSize: 14, weight: .bold)

        captionTag.text = caption
        captionTag.textColor = UIColor.white.withAlphaComponent(0.7)
        captionTag.font = GlyphScribe.body(11, medium: true)

        valueText.text = "0"
        valueText.textColor = .white
        valueText.font = GlyphScribe.digit(20)
        valueText.adjustsFontSizeToFitWidth = true
        valueText.minimumScaleFactor = 0.6

        configure()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func configure() {
        addSubview(backplate)
        backplate.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            backplate.topAnchor.constraint(equalTo: topAnchor),
            backplate.leadingAnchor.constraint(equalTo: leadingAnchor),
            backplate.trailingAnchor.constraint(equalTo: trailingAnchor),
            backplate.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        let head = UIStackView(arrangedSubviews: [glyph, captionTag])
        head.axis = .horizontal
        head.spacing = 4
        head.alignment = .center

        let column = UIStackView(arrangedSubviews: [head, valueText])
        column.axis = .vertical
        column.spacing = 2
        column.alignment = .leading
        column.translatesAutoresizingMaskIntoConstraints = false
        addSubview(column)
        NSLayoutConstraint.activate([
            column.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            column.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -10),
            column.centerYAnchor.constraint(equalTo: centerYAnchor),
            glyph.widthAnchor.constraint(equalToConstant: 18),
            glyph.heightAnchor.constraint(equalToConstant: 18)
        ])

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.18
        layer.shadowRadius = 6
        layer.shadowOffset = .init(width: 0, height: 3)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        backplate.layer.cornerRadius = HeftRuler.corner(14)
        backplate.clipsToBounds = true
    }

    func paint(_ hues: [UIColor]) { backplate.dye(with: hues) }

    func updateValue(_ text: String) {
        valueText.text = text
        UIView.animate(withDuration: 0.18, animations: {
            self.valueText.transform = CGAffineTransform(scaleX: 1.16, y: 1.16)
        }, completion: { _ in
            UIView.animate(withDuration: 0.18) {
                self.valueText.transform = .identity
            }
        })
    }
}
