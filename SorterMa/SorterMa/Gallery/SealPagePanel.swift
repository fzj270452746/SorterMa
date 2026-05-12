//
//  SealPagePanel.swift
//  SorterMa
//

import UIKit

final class SealPagePanel: UIView {

    var pageCompleted: ((Int) -> Void)?

    private let canvas = UIView()
    private let stripe = UIView()
    private let captionTag = UILabel()
    private let pageTag = UILabel()
    private let slotsRow = UIStackView()
    private var slots: [SealSlot] = []
    private(set) var pagesSealed: Int = 0
    private var filledCount: Int = 0
    private let slotCount: Int

    init(slotCount: Int = 5) {
        self.slotCount = slotCount
        super.init(frame: .zero)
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

        stripe.backgroundColor = TinctureVault.hibiscus
        stripe.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(stripe)

        captionTag.text = "SEALS"
        captionTag.textColor = TinctureVault.cinderGrey
        captionTag.font = GlyphScribe.body(10, medium: true)
        captionTag.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(captionTag)

        pageTag.text = "PAGE 1"
        pageTag.textColor = TinctureVault.velvetNight
        pageTag.font = GlyphScribe.digit(11)
        pageTag.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(pageTag)

        slotsRow.axis = .horizontal
        slotsRow.spacing = 4
        slotsRow.distribution = .fillEqually
        slotsRow.alignment = .center
        slotsRow.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(slotsRow)

        for _ in 0..<slotCount {
            let s = SealSlot()
            slots.append(s)
            slotsRow.addArrangedSubview(s)
        }

        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: topAnchor),
            canvas.leadingAnchor.constraint(equalTo: leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: bottomAnchor),

            stripe.topAnchor.constraint(equalTo: canvas.topAnchor),
            stripe.leadingAnchor.constraint(equalTo: canvas.leadingAnchor),
            stripe.bottomAnchor.constraint(equalTo: canvas.bottomAnchor),
            stripe.widthAnchor.constraint(equalToConstant: 4),

            captionTag.leadingAnchor.constraint(equalTo: stripe.trailingAnchor, constant: 6),
            captionTag.topAnchor.constraint(equalTo: canvas.topAnchor, constant: 6),

            pageTag.leadingAnchor.constraint(equalTo: stripe.trailingAnchor, constant: 6),
            pageTag.topAnchor.constraint(equalTo: captionTag.bottomAnchor, constant: 2),

            slotsRow.leadingAnchor.constraint(equalTo: stripe.trailingAnchor, constant: 6),
            slotsRow.trailingAnchor.constraint(equalTo: canvas.trailingAnchor, constant: -6),
            slotsRow.bottomAnchor.constraint(equalTo: canvas.bottomAnchor, constant: -8),
            slotsRow.heightAnchor.constraint(equalToConstant: 14)
        ])
    }

    func reset() {
        pagesSealed = 0
        filledCount = 0
        pageTag.text = "PAGE 1"
        slots.forEach { $0.clear(animated: false) }
    }

    @discardableResult
    func stamp(tint: UIColor = TinctureVault.hibiscus) -> Bool {
        guard filledCount < slots.count else { return false }
        slots[filledCount].press(tint: tint)
        filledCount += 1
        if filledCount == slots.count {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [weak self] in
                self?.finishPage()
            }
            return true
        }
        return false
    }

    private func finishPage() {
        pagesSealed += 1
        let completedPage = pagesSealed
        let flash = UIView(frame: canvas.bounds)
        flash.backgroundColor = TinctureVault.hibiscus.withAlphaComponent(0.22)
        flash.alpha = 0
        flash.isUserInteractionEnabled = false
        canvas.addSubview(flash)
        UIView.animate(withDuration: 0.2, animations: {
            flash.alpha = 1
            self.slots.forEach { $0.transform = CGAffineTransform(scaleX: 1.08, y: 1.08) }
        }) { _ in
            UIView.animate(withDuration: 0.5, animations: {
                flash.alpha = 0
                self.slots.forEach { slot in
                    slot.transform = .identity
                    slot.alpha = 0
                }
            }, completion: { _ in
                flash.removeFromSuperview()
                self.filledCount = 0
                self.slots.forEach {
                    $0.clear(animated: false)
                    $0.alpha = 1
                }
                self.pageTag.text = "PAGE \(self.pagesSealed + 1)"
                UIView.animate(withDuration: 0.18, animations: {
                    self.pageTag.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
                }) { _ in
                    UIView.animate(withDuration: 0.18) {
                        self.pageTag.transform = .identity
                    }
                }
                self.pageCompleted?(completedPage)
            })
        }
    }
}

final class SealSlot: UIView {

    private let frame_ = CALayer()
    private let inkSquare = UIView()
    private let glyphLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .clear

        layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.55).cgColor
        layer.borderWidth = 0.8
        layer.cornerRadius = 2
        backgroundColor = TinctureVault.parchment

        inkSquare.backgroundColor = TinctureVault.hibiscus
        inkSquare.layer.cornerRadius = 1
        inkSquare.alpha = 0
        inkSquare.isUserInteractionEnabled = false
        inkSquare.translatesAutoresizingMaskIntoConstraints = false
        addSubview(inkSquare)

        glyphLabel.text = "印"
        glyphLabel.textAlignment = .center
        glyphLabel.textColor = TinctureVault.softIvory
        glyphLabel.font = .systemFont(ofSize: 9, weight: .heavy)
        glyphLabel.alpha = 0
        glyphLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(glyphLabel)

        NSLayoutConstraint.activate([
            inkSquare.topAnchor.constraint(equalTo: topAnchor, constant: 1),
            inkSquare.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 1),
            inkSquare.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -1),
            inkSquare.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -1),
            glyphLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            glyphLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    func press(tint: UIColor) {
        inkSquare.backgroundColor = tint
        inkSquare.transform = CGAffineTransform(scaleX: 1.6, y: 1.6).rotated(by: -0.18)
        glyphLabel.transform = CGAffineTransform(scaleX: 1.6, y: 1.6).rotated(by: -0.18)
        UIView.animate(withDuration: 0.16,
                       delay: 0,
                       usingSpringWithDamping: 0.55,
                       initialSpringVelocity: 0.6,
                       options: []) {
            self.inkSquare.alpha = 1
            self.glyphLabel.alpha = 1
            let rot = CGFloat.random(in: -0.12...0.12)
            self.inkSquare.transform = CGAffineTransform(rotationAngle: rot)
            self.glyphLabel.transform = CGAffineTransform(rotationAngle: rot)
        }
    }

    func clear(animated: Bool) {
        let act = {
            self.inkSquare.alpha = 0
            self.glyphLabel.alpha = 0
            self.inkSquare.transform = .identity
            self.glyphLabel.transform = .identity
        }
        if animated {
            UIView.animate(withDuration: 0.18, animations: act)
        } else {
            act()
        }
    }
}
