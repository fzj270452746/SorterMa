//
//  ChipMedallion.swift
//  SorterMa
//

import UIKit

final class ChipMedallion: UIView {

    private let canvas = UIView()
    private let stripe = UIView()
    private let glyph = UIImageView()
    private let captionTag = UILabel()
    private let valueText = UILabel()
    private var accent: UIColor = TinctureVault.cobaltSky

    init(emblem: String, caption: String) {
        super.init(frame: .zero)
        glyph.image = UIImage(systemName: emblem)
        glyph.tintColor = TinctureVault.cinderGrey
        glyph.contentMode = .scaleAspectFit
        glyph.preferredSymbolConfiguration = .init(pointSize: 12, weight: .bold)

        captionTag.text = caption
        captionTag.textColor = TinctureVault.cinderGrey
        captionTag.font = GlyphScribe.body(10, medium: true)
        captionTag.adjustsFontSizeToFitWidth = true
        captionTag.minimumScaleFactor = 0.6
        captionTag.numberOfLines = 1
        captionTag.lineBreakMode = .byClipping
        captionTag.setContentCompressionResistancePriority(.required, for: .horizontal)
        captionTag.setContentHuggingPriority(.defaultLow, for: .horizontal)

        valueText.text = "0"
        valueText.textColor = TinctureVault.velvetNight
        valueText.font = GlyphScribe.digit(18)
        valueText.adjustsFontSizeToFitWidth = true
        valueText.minimumScaleFactor = 0.5

        configure()
    }

    required init?(coder: NSCoder) { fatalError() }

    private func configure() {
        canvas.backgroundColor = TinctureVault.softIvory
        canvas.layer.cornerRadius = 3
        canvas.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.4).cgColor
        canvas.layer.borderWidth = 0.6
        canvas.translatesAutoresizingMaskIntoConstraints = false
        addSubview(canvas)

        stripe.backgroundColor = accent
        stripe.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(stripe)

        let head = UIStackView(arrangedSubviews: [glyph, captionTag])
        head.axis = .horizontal
        head.spacing = 4
        head.alignment = .center

        let column = UIStackView(arrangedSubviews: [head, valueText])
        column.axis = .vertical
        column.spacing = 2
        column.alignment = .leading
        column.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(column)

        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: topAnchor),
            canvas.leadingAnchor.constraint(equalTo: leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: bottomAnchor),

            stripe.topAnchor.constraint(equalTo: canvas.topAnchor),
            stripe.leadingAnchor.constraint(equalTo: canvas.leadingAnchor),
            stripe.bottomAnchor.constraint(equalTo: canvas.bottomAnchor),
            stripe.widthAnchor.constraint(equalToConstant: 4),

            column.leadingAnchor.constraint(equalTo: stripe.trailingAnchor, constant: 8),
            column.trailingAnchor.constraint(lessThanOrEqualTo: canvas.trailingAnchor, constant: -8),
            column.centerYAnchor.constraint(equalTo: canvas.centerYAnchor),
            glyph.widthAnchor.constraint(equalToConstant: 14),
            glyph.heightAnchor.constraint(equalToConstant: 14)
        ])
    }

    func paint(_ hues: [UIColor]) {
        accent = hues.first ?? TinctureVault.cobaltSky
        stripe.backgroundColor = accent
        glyph.tintColor = accent
    }

    func updateValue(_ text: String) {
        valueText.text = text
        UIView.animate(withDuration: 0.18, animations: {
            self.valueText.transform = CGAffineTransform(scaleX: 1.12, y: 1.12)
        }, completion: { _ in
            UIView.animate(withDuration: 0.18) {
                self.valueText.transform = .identity
            }
        })
    }
}
