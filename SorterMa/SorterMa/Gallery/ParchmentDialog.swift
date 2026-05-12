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
    private let topBand = UIView()
    private let bottomBand = UIView()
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
        scrim.backgroundColor = TinctureVault.velvetNight.withAlphaComponent(0.45)
        scrim.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrim)
        NSLayoutConstraint.activate([
            scrim.topAnchor.constraint(equalTo: view.topAnchor),
            scrim.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrim.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrim.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        let accent = theme.hues.first ?? TinctureVault.hibiscus

        card.backgroundColor = TinctureVault.softIvory
        card.layer.cornerRadius = 4
        card.layer.borderColor = TinctureVault.velvetNight.withAlphaComponent(0.7).cgColor
        card.layer.borderWidth = 1.2
        card.layer.shadowColor = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.32
        card.layer.shadowRadius = 18
        card.layer.shadowOffset = .init(width: 0, height: 4)
        card.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(card)

        let pad: CGFloat = HeftRuler.isPad ? 60 : 28
        let maxW: CGFloat = HeftRuler.isPad ? 440 : 320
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

        topBand.backgroundColor = accent
        topBand.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(topBand)

        bottomBand.backgroundColor = accent
        bottomBand.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(bottomBand)

        NSLayoutConstraint.activate([
            topBand.topAnchor.constraint(equalTo: card.topAnchor),
            topBand.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            topBand.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            topBand.heightAnchor.constraint(equalToConstant: 10),

            bottomBand.bottomAnchor.constraint(equalTo: card.bottomAnchor),
            bottomBand.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            bottomBand.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            bottomBand.heightAnchor.constraint(equalToConstant: 10)
        ])

        crown.image = UIImage(systemName: glyphName)
        crown.tintColor = accent
        crown.contentMode = .scaleAspectFit
        crown.preferredSymbolConfiguration = .init(pointSize: 26, weight: .bold)
        crown.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(crown)

        titleScribe.text = header
        titleScribe.textColor = TinctureVault.velvetNight
        titleScribe.font = GlyphScribe.heading(20, heavy: true)
        titleScribe.textAlignment = .left
        titleScribe.numberOfLines = 0

        bodyScribe.text = lore
        bodyScribe.textColor = TinctureVault.cinderGrey
        bodyScribe.font = GlyphScribe.body(14)
        bodyScribe.textAlignment = .left
        bodyScribe.numberOfLines = 0

        buttonRail.axis = .vertical
        buttonRail.spacing = 10
        buttonRail.alignment = .fill

        let headRow = UIStackView(arrangedSubviews: [crown, titleScribe])
        headRow.axis = .horizontal
        headRow.alignment = .center
        headRow.spacing = 10
        headRow.translatesAutoresizingMaskIntoConstraints = false

        let column = UIStackView(arrangedSubviews: [headRow, bodyScribe, buttonRail])
        column.axis = .vertical
        column.spacing = 14
        column.alignment = .fill
        column.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(column)
        NSLayoutConstraint.activate([
            column.topAnchor.constraint(equalTo: topBand.bottomAnchor, constant: 22),
            column.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 24),
            column.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -24),
            column.bottomAnchor.constraint(equalTo: bottomBand.topAnchor, constant: -22),
            crown.widthAnchor.constraint(equalToConstant: 28),
            crown.heightAnchor.constraint(equalToConstant: 28)
        ])

        for choice in choices {
            let pad = PressableLozenge(title: choice.label, hues: choice.hues)
            pad.heightAnchor.constraint(equalToConstant: 46).isActive = true
            pad.grip = { [weak self] in
                self?.dismiss(animated: true) { choice.action() }
            }
            buttonRail.addArrangedSubview(pad)
        }

        card.transform = CGAffineTransform(translationX: 0, y: 30)
        card.alpha = 0
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        UIView.animate(withDuration: 0.32, delay: 0,
                       usingSpringWithDamping: 0.85, initialSpringVelocity: 0.4,
                       options: [.curveEaseOut]) {
            self.card.transform = .identity
            self.card.alpha = 1
        }
        QuiverPulse.stir(.snap)
    }
}
