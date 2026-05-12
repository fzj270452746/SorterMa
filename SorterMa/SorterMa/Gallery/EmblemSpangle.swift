//
//  EmblemSpangle.swift
//  SorterMa
//

import UIKit

final class EmblemSpangle: UIView {

    private let canvas = UIView()
    private let glyph = UIImageView()
    private let cornerTL = UIView()
    private let cornerTR = UIView()
    private let cornerBL = UIView()
    private let cornerBR = UIView()
    private var accent: UIColor = TinctureVault.hibiscus

    init(emblem: String, hues: [UIColor]) {
        super.init(frame: .zero)
        accent = hues.first ?? TinctureVault.hibiscus
        glyph.image = UIImage(systemName: emblem)
        glyph.tintColor = accent
        glyph.contentMode = .scaleAspectFit
        glyph.preferredSymbolConfiguration = .init(pointSize: 32, weight: .heavy)

        canvas.backgroundColor = TinctureVault.softIvory
        canvas.layer.borderColor = accent.cgColor
        canvas.layer.borderWidth = 1.4
        canvas.layer.cornerRadius = 4
        canvas.translatesAutoresizingMaskIntoConstraints = false
        addSubview(canvas)

        for v in [cornerTL, cornerTR, cornerBL, cornerBR] {
            v.backgroundColor = accent
            v.translatesAutoresizingMaskIntoConstraints = false
            canvas.addSubview(v)
        }

        canvas.addSubview(glyph)
        glyph.translatesAutoresizingMaskIntoConstraints = false

        let cornerSize: CGFloat = 8
        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: topAnchor),
            canvas.leadingAnchor.constraint(equalTo: leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: bottomAnchor),

            cornerTL.topAnchor.constraint(equalTo: canvas.topAnchor, constant: 4),
            cornerTL.leadingAnchor.constraint(equalTo: canvas.leadingAnchor, constant: 4),
            cornerTL.widthAnchor.constraint(equalToConstant: cornerSize),
            cornerTL.heightAnchor.constraint(equalToConstant: cornerSize),

            cornerTR.topAnchor.constraint(equalTo: canvas.topAnchor, constant: 4),
            cornerTR.trailingAnchor.constraint(equalTo: canvas.trailingAnchor, constant: -4),
            cornerTR.widthAnchor.constraint(equalToConstant: cornerSize),
            cornerTR.heightAnchor.constraint(equalToConstant: cornerSize),

            cornerBL.bottomAnchor.constraint(equalTo: canvas.bottomAnchor, constant: -4),
            cornerBL.leadingAnchor.constraint(equalTo: canvas.leadingAnchor, constant: 4),
            cornerBL.widthAnchor.constraint(equalToConstant: cornerSize),
            cornerBL.heightAnchor.constraint(equalToConstant: cornerSize),

            cornerBR.bottomAnchor.constraint(equalTo: canvas.bottomAnchor, constant: -4),
            cornerBR.trailingAnchor.constraint(equalTo: canvas.trailingAnchor, constant: -4),
            cornerBR.widthAnchor.constraint(equalToConstant: cornerSize),
            cornerBR.heightAnchor.constraint(equalToConstant: cornerSize),

            glyph.centerXAnchor.constraint(equalTo: canvas.centerXAnchor),
            glyph.centerYAnchor.constraint(equalTo: canvas.centerYAnchor),
            glyph.widthAnchor.constraint(equalTo: canvas.widthAnchor, multiplier: 0.55),
            glyph.heightAnchor.constraint(equalTo: canvas.heightAnchor, multiplier: 0.55)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    func swap(emblem: String, hues: [UIColor]) {
        accent = hues.first ?? TinctureVault.hibiscus
        glyph.image = UIImage(systemName: emblem)
        glyph.tintColor = accent
        canvas.layer.borderColor = accent.cgColor
        for v in [cornerTL, cornerTR, cornerBL, cornerBR] { v.backgroundColor = accent }
    }
}
