//
//  ParchmentDialog.swift
//  SorterMa
//

import UIKit

enum ParchmentTheme {
    case warm, cool, peril, triumph

    var hues: [UIColor] {
        switch self {
        case .warm:    return [TinctureVault.peachBloom, TinctureVault.hibiscus]
        case .cool:    return [TinctureVault.cobaltSky, TinctureVault.orchid]
        case .peril:   return [TinctureVault.emberRose, TinctureVault.perilCrimson]
        case .triumph: return [TinctureVault.limeZest, TinctureVault.aquaFlare]
        }
    }
}

struct ParchmentChoice {
    let label: String
    let hues: [UIColor]
    let action: () -> Void
}

final class ParchmentDialog: UIViewController {

    private let scrim = UIView()
    private let card = UIView()
    private let crest = PlinthGradient(hues: [TinctureVault.orchid, TinctureVault.cobaltSky])
    private let crown = UIImageView()
    private let titleScribe = UILabel()
    private let bodyScribe = UILabel()
    private let buttonRail = UIStackView()

    private let header: String
    private let lore: String
    private let theme: ParchmentTheme
    private let choices: [ParchmentChoice]
    private let glyphName: String

    init(header: String, lore: String, theme: ParchmentTheme = .cool,
         glyphName: String = "sparkles", choices: [ParchmentChoice]) {
        self.header = header
        self.lore = lore
        self.theme = theme
        self.glyphName = glyphName
        self.choices = choices
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear
        scrim.backgroundColor = UIColor.black.withAlphaComponent(0.55)
        scrim.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrim)
        NSLayoutConstraint.activate([
            scrim.topAnchor.constraint(equalTo: view.topAnchor),
            scrim.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrim.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrim.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        card.backgroundColor = TinctureVault.softIvory
        card.layer.cornerRadius = HeftRuler.corner(28)
        card.layer.shadowColor = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.35
        card.layer.shadowRadius = 22
        card.layer.shadowOffset = .init(width: 0, height: 8)
        card.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(card)

        let pad: CGFloat = HeftRuler.isPad ? 60 : 28
        let maxW: CGFloat = HeftRuler.isPad ? 460 : 340
        let widthFill = card.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -pad * 2)
        widthFill.priority = .defaultHigh
        NSLayoutConstraint.activate([
            card.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            card.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            card.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: pad),
            card.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -pad),
            card.widthAnchor.constraint(lessThanOrEqualToConstant: maxW),
            widthFill
        ])

        crest.dye(with: theme.hues)
        crest.layer.cornerRadius = HeftRuler.corner(38)
        crest.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(crest)
        NSLayoutConstraint.activate([
            crest.centerXAnchor.constraint(equalTo: card.centerXAnchor),
            crest.topAnchor.constraint(equalTo: card.topAnchor, constant: -36),
            crest.widthAnchor.constraint(equalToConstant: 76),
            crest.heightAnchor.constraint(equalToConstant: 76)
        ])

        crown.image = UIImage(systemName: glyphName)
        crown.tintColor = .white
        crown.contentMode = .scaleAspectFit
        crown.preferredSymbolConfiguration = .init(pointSize: 30, weight: .bold)
        crown.translatesAutoresizingMaskIntoConstraints = false
        crest.addSubview(crown)
        NSLayoutConstraint.activate([
            crown.centerXAnchor.constraint(equalTo: crest.centerXAnchor),
            crown.centerYAnchor.constraint(equalTo: crest.centerYAnchor),
            crown.widthAnchor.constraint(equalToConstant: 36),
            crown.heightAnchor.constraint(equalToConstant: 36)
        ])

        titleScribe.text = header
        titleScribe.textColor = TinctureVault.velvetNight
        titleScribe.font = GlyphScribe.heading(22, heavy: true)
        titleScribe.textAlignment = .center
        titleScribe.numberOfLines = 0

        bodyScribe.text = lore
        bodyScribe.textColor = TinctureVault.cinderGrey
        bodyScribe.font = GlyphScribe.body(15)
        bodyScribe.textAlignment = .center
        bodyScribe.numberOfLines = 0

        buttonRail.axis = .vertical
        buttonRail.spacing = 12
        buttonRail.alignment = .fill

        let column = UIStackView(arrangedSubviews: [titleScribe, bodyScribe, buttonRail])
        column.axis = .vertical
        column.spacing = 14
        column.alignment = .fill
        column.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(column)
        NSLayoutConstraint.activate([
            column.topAnchor.constraint(equalTo: crest.bottomAnchor, constant: 16),
            column.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 24),
            column.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -24),
            column.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -22)
        ])

        for choice in choices {
            let pad = PressableLozenge(title: choice.label, hues: choice.hues)
            pad.heightAnchor.constraint(equalToConstant: 50).isActive = true
            pad.grip = { [weak self] in
                self?.dismiss(animated: true) { choice.action() }
            }
            buttonRail.addArrangedSubview(pad)
        }

        card.transform = CGAffineTransform(scaleX: 0.7, y: 0.7).translatedBy(x: 0, y: 30)
        card.alpha = 0
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        UIView.animate(withDuration: 0.4, delay: 0,
                       usingSpringWithDamping: 0.7, initialSpringVelocity: 0.4,
                       options: [.curveEaseOut]) {
            self.card.transform = .identity
            self.card.alpha = 1
        }
        QuiverPulse.stir(.snap)
    }
}
