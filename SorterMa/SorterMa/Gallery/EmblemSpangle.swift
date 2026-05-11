//
//  EmblemSpangle.swift
//  SorterMa
//

import UIKit

final class EmblemSpangle: UIView {

    private let crest = PlinthGradient(hues: [TinctureVault.peachBloom, TinctureVault.hibiscus])
    private let glyph = UIImageView()
    private let halo = UIView()

    init(emblem: String, hues: [UIColor]) {
        super.init(frame: .zero)
        crest.dye(with: hues)
        glyph.image = UIImage(systemName: emblem)
        glyph.tintColor = .white
        glyph.contentMode = .scaleAspectFit
        glyph.preferredSymbolConfiguration = .init(pointSize: 28, weight: .heavy)

        halo.backgroundColor = UIColor.white.withAlphaComponent(0.16)
        halo.translatesAutoresizingMaskIntoConstraints = false

        addSubview(crest)
        crest.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            crest.topAnchor.constraint(equalTo: topAnchor),
            crest.leadingAnchor.constraint(equalTo: leadingAnchor),
            crest.trailingAnchor.constraint(equalTo: trailingAnchor),
            crest.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        crest.addSubview(halo)
        NSLayoutConstraint.activate([
            halo.centerXAnchor.constraint(equalTo: crest.centerXAnchor),
            halo.centerYAnchor.constraint(equalTo: crest.centerYAnchor),
            halo.widthAnchor.constraint(equalTo: crest.widthAnchor, multiplier: 0.7),
            halo.heightAnchor.constraint(equalTo: crest.heightAnchor, multiplier: 0.7)
        ])

        crest.addSubview(glyph)
        glyph.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            glyph.centerXAnchor.constraint(equalTo: crest.centerXAnchor),
            glyph.centerYAnchor.constraint(equalTo: crest.centerYAnchor),
            glyph.widthAnchor.constraint(equalTo: crest.widthAnchor, multiplier: 0.55),
            glyph.heightAnchor.constraint(equalTo: crest.heightAnchor, multiplier: 0.55)
        ])

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 14
        layer.shadowOffset = .init(width: 0, height: 6)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        crest.layer.cornerRadius = bounds.height * 0.32
        crest.clipsToBounds = true
        halo.layer.cornerRadius = halo.bounds.height * 0.32
    }

    func swap(emblem: String, hues: [UIColor]) {
        glyph.image = UIImage(systemName: emblem)
        crest.dye(with: hues)
    }
}
