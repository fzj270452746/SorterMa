//
//  ChronicleScrollController.swift
//  SorterMa
//

import UIKit

final class ChronicleScrollController: UIViewController {

    private let backdrop = SpeckBackdrop()
    private let card = UIView()
    private let titleScribe = UILabel()
    private let closeStud = CircleStud(glyphName: "xmark",
                                       hues: [TinctureVault.cinderGrey, TinctureVault.cinderGrey])
    private let scroller = UIScrollView()
    private let column = UIStackView()
    private let blank = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
        view.backgroundColor = TinctureVault.velvetNight.withAlphaComponent(0.4)

        view.addSubview(backdrop)
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        backdrop.alpha = 0.5

        card.backgroundColor = TinctureVault.softIvory
        card.layer.cornerRadius = 4
        card.layer.borderColor = TinctureVault.velvetNight.withAlphaComponent(0.7).cgColor
        card.layer.borderWidth = 1.2
        card.layer.shadowColor = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.3
        card.layer.shadowRadius = 18
        card.layer.shadowOffset = .init(width: 0, height: 6)
        card.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(card)

        let topBand = UIView()
        topBand.backgroundColor = TinctureVault.hibiscus
        topBand.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(topBand)
        NSLayoutConstraint.activate([
            topBand.topAnchor.constraint(equalTo: card.topAnchor),
            topBand.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            topBand.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            topBand.heightAnchor.constraint(equalToConstant: 8)
        ])

        titleScribe.text = "Chronicle"
        titleScribe.font = GlyphScribe.heading(22, heavy: true)
        titleScribe.textColor = TinctureVault.velvetNight

        closeStud.grip = { [weak self] in self?.dismiss(animated: true) }

        let header = UIStackView(arrangedSubviews: [titleScribe, UIView(), closeStud])
        header.axis = .horizontal
        header.alignment = .center
        header.translatesAutoresizingMaskIntoConstraints = false

        scroller.translatesAutoresizingMaskIntoConstraints = false
        scroller.alwaysBounceVertical = true
        scroller.indicatorStyle = .black

        column.axis = .vertical
        column.spacing = 10
        column.translatesAutoresizingMaskIntoConstraints = false

        scroller.addSubview(column)
        card.addSubview(header)
        card.addSubview(scroller)

        let pad: CGFloat = HeftRuler.isPad ? 64 : 18
        let widthFill = card.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -pad * 2)
        widthFill.priority = .defaultHigh
        NSLayoutConstraint.activate([
            card.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            card.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            card.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: pad),
            card.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -pad),
            card.widthAnchor.constraint(lessThanOrEqualToConstant: 480),
            widthFill,
            card.heightAnchor.constraint(equalToConstant: 520),

            header.topAnchor.constraint(equalTo: card.topAnchor, constant: 22),
            header.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 22),
            header.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -22),

            closeStud.widthAnchor.constraint(equalToConstant: 38),
            closeStud.heightAnchor.constraint(equalToConstant: 38),

            scroller.topAnchor.constraint(equalTo: header.bottomAnchor, constant: 16),
            scroller.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 22),
            scroller.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -22),
            scroller.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -22),

            column.topAnchor.constraint(equalTo: scroller.topAnchor),
            column.leadingAnchor.constraint(equalTo: scroller.leadingAnchor),
            column.trailingAnchor.constraint(equalTo: scroller.trailingAnchor),
            column.bottomAnchor.constraint(equalTo: scroller.bottomAnchor),
            column.widthAnchor.constraint(equalTo: scroller.widthAnchor)
        ])

        column.addArrangedSubview(buildSummary())
        column.addArrangedSubview(buildPinnacles())

        let entries = CairnStore.chronicle()
        if entries.isEmpty {
            blank.text = "No runs yet. Time to put a tile down."
            blank.font = GlyphScribe.body(13)
            blank.textColor = TinctureVault.cinderGrey
            blank.numberOfLines = 0
            blank.textAlignment = .center
            column.addArrangedSubview(blank)
        } else {
            for e in entries {
                column.addArrangedSubview(buildEntry(e))
            }
        }
    }

    private func buildSummary() -> UIView {
        let plate = UIView()
        plate.backgroundColor = TinctureVault.parchment
        plate.layer.cornerRadius = 3
        plate.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.4).cgColor
        plate.layer.borderWidth = 0.6

        let runs = makeStat(title: "Runs", value: "\(CairnStore.totalRuns)")
        let melds = makeStat(title: "Melds", value: "\(CairnStore.totalMelds)")
        let chain = makeStat(title: "Best Chain", value: "\(CairnStore.longestChain)")

        let row = UIStackView(arrangedSubviews: [runs, melds, chain])
        row.axis = .horizontal
        row.distribution = .fillEqually
        row.spacing = 6
        row.translatesAutoresizingMaskIntoConstraints = false

        plate.addSubview(row)
        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: plate.topAnchor, constant: 14),
            row.leadingAnchor.constraint(equalTo: plate.leadingAnchor, constant: 14),
            row.trailingAnchor.constraint(equalTo: plate.trailingAnchor, constant: -14),
            row.bottomAnchor.constraint(equalTo: plate.bottomAnchor, constant: -14)
        ])
        return plate
    }

    private func makeStat(title: String, value: String) -> UIView {
        let v = UIView()
        let cap = UILabel()
        cap.text = title
        cap.font = GlyphScribe.body(11, medium: true)
        cap.textColor = TinctureVault.cinderGrey
        cap.textAlignment = .center
        let val = UILabel()
        val.text = value
        val.font = GlyphScribe.digit(22)
        val.textColor = TinctureVault.velvetNight
        val.textAlignment = .center
        let col = UIStackView(arrangedSubviews: [val, cap])
        col.axis = .vertical
        col.spacing = 2
        col.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(col)
        NSLayoutConstraint.activate([
            col.topAnchor.constraint(equalTo: v.topAnchor),
            col.bottomAnchor.constraint(equalTo: v.bottomAnchor),
            col.leadingAnchor.constraint(equalTo: v.leadingAnchor),
            col.trailingAnchor.constraint(equalTo: v.trailingAnchor)
        ])
        return v
    }

    private func buildPinnacles() -> UIView {
        let plate = UIView()
        plate.backgroundColor = .clear
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false
        for mode in BoutMode.allCases {
            let row = UILabel()
            row.attributedText = NSMutableAttributedString()
                .merged(text: mode.headline + " ", color: TinctureVault.velvetNight, font: GlyphScribe.body(13, medium: true))
                .merged(text: " BEST \(CairnStore.pinnacle(of: mode))",
                        color: TinctureVault.cinderGrey,
                        font: GlyphScribe.digit(13))
            stack.addArrangedSubview(row)
        }
        plate.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: plate.topAnchor),
            stack.bottomAnchor.constraint(equalTo: plate.bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: plate.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: plate.trailingAnchor)
        ])
        return plate
    }

    private func buildEntry(_ entry: ChronicleEntry) -> UIView {
        let plate = UIView()
        plate.backgroundColor = TinctureVault.softIvory
        plate.layer.cornerRadius = 3
        plate.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.35).cgColor
        plate.layer.borderWidth = 0.6

        let mode = BoutMode(rawValue: entry.modeTag) ?? .endless
        let badge = UILabel()
        badge.text = " \(mode.kanji) \(mode.headline) "
        badge.font = GlyphScribe.body(11, medium: true)
        badge.textColor = .white
        badge.backgroundColor = mode.palette.first ?? TinctureVault.hibiscus
        badge.layer.cornerRadius = 2
        badge.layer.masksToBounds = true
        badge.textAlignment = .center

        let score = UILabel()
        score.text = "Score \(entry.score)"
        score.font = GlyphScribe.digit(15)
        score.textColor = TinctureVault.velvetNight

        let detail = UILabel()
        detail.text = "Melds \(entry.melds) · Chain \(entry.peakChain) · \(formatStamp(entry.stamp))"
        detail.font = GlyphScribe.body(11)
        detail.textColor = TinctureVault.cinderGrey

        let column = UIStackView(arrangedSubviews: [score, detail])
        column.axis = .vertical
        column.spacing = 2
        column.translatesAutoresizingMaskIntoConstraints = false

        let row = UIStackView(arrangedSubviews: [badge, column])
        row.axis = .horizontal
        row.alignment = .center
        row.spacing = 12
        row.translatesAutoresizingMaskIntoConstraints = false

        plate.addSubview(row)
        NSLayoutConstraint.activate([
            row.topAnchor.constraint(equalTo: plate.topAnchor, constant: 10),
            row.leadingAnchor.constraint(equalTo: plate.leadingAnchor, constant: 12),
            row.trailingAnchor.constraint(equalTo: plate.trailingAnchor, constant: -12),
            row.bottomAnchor.constraint(equalTo: plate.bottomAnchor, constant: -10),
            badge.heightAnchor.constraint(equalToConstant: 22)
        ])
        return plate
    }

    private func formatStamp(_ d: Date) -> String {
        let f = DateFormatter()
        f.dateStyle = .short
        f.timeStyle = .short
        return f.string(from: d)
    }
}

extension NSMutableAttributedString {
    func merged(text: String, color: UIColor, font: UIFont) -> NSMutableAttributedString {
        append(NSAttributedString(string: text, attributes: [.foregroundColor: color, .font: font]))
        return self
    }
}
