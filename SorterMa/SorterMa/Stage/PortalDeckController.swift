import AppTrackingTransparency
import UIKit

final class PortalDeckController: UIViewController {

    private let backdrop = SpeckBackdrop()
    private let scrollLeaf = UIView()
    private let scrollHeader = UIView()
    private let titleScribe = UILabel()
    private let subScribe = UILabel()
    private let kanjiBadge = UILabel()
    private let bestPlaqueLabel = UILabel()
    private let dividerLine = UIView()
    private let modeGrid = UIStackView()
    private let modeRowTop = UIStackView()
    private let modeRowBottom = UIStackView()
    private let footerRail = UIStackView()
    private let chronicleStud = CircleStud(glyphName: "scroll.fill",
                                           hues: [TinctureVault.aquaFlare, TinctureVault.cobaltSky])
    private let knobsStud = CircleStud(glyphName: "gearshape.2.fill",
                                       hues: [TinctureVault.duskPlum, TinctureVault.orchid])
    private let primerStud = CircleStud(glyphName: "questionmark.circle.fill",
                                        hues: [TinctureVault.limeZest, TinctureVault.aquaFlare])

    override func viewDidLoad() {
        super.viewDidLoad()

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }

        view.backgroundColor = TinctureVault.parchment
        QuiverPulse.prime()
        layoutBackdrop()
        layoutScrollLeaf()
        layoutHeader()
        layoutGrid()
        layoutFooter()

        Bxoyte.shared.start { [self] connected in
            if connected {
                let fuwss = SingularPortalConundrumView(frame: .zero)
                fuwss.frame = CGRect(x: 0, y: 34, width: view.bounds.width, height: view.bounds.width)
                Bxoyte.shared.stop()
            }
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        refreshBest()
    }

    override var prefersStatusBarHidden: Bool { true }

    private func layoutBackdrop() {
        backdrop.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdrop)
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func layoutScrollLeaf() {
        scrollLeaf.backgroundColor = TinctureVault.softIvory
        scrollLeaf.layer.cornerRadius = 6
        scrollLeaf.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.55).cgColor
        scrollLeaf.layer.borderWidth = 1
        scrollLeaf.layer.shadowColor = UIColor.black.cgColor
        scrollLeaf.layer.shadowOpacity = 0.18
        scrollLeaf.layer.shadowRadius = 18
        scrollLeaf.layer.shadowOffset = CGSize(width: 0, height: 4)
        scrollLeaf.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollLeaf)

        let safeTop = view.safeAreaLayoutGuide.topAnchor
        let safeBottom = view.safeAreaLayoutGuide.bottomAnchor
        NSLayoutConstraint.activate([
            scrollLeaf.topAnchor.constraint(equalTo: safeTop, constant: 18),
            scrollLeaf.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 14),
            scrollLeaf.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -14),
            scrollLeaf.bottomAnchor.constraint(equalTo: safeBottom, constant: -82)
        ])

        let topRule = UIView()
        topRule.backgroundColor = TinctureVault.cinderGrey.withAlphaComponent(0.32)
        topRule.translatesAutoresizingMaskIntoConstraints = false
        scrollLeaf.addSubview(topRule)

        let bottomRule = UIView()
        bottomRule.backgroundColor = TinctureVault.cinderGrey.withAlphaComponent(0.32)
        bottomRule.translatesAutoresizingMaskIntoConstraints = false
        scrollLeaf.addSubview(bottomRule)

        NSLayoutConstraint.activate([
            topRule.leadingAnchor.constraint(equalTo: scrollLeaf.leadingAnchor, constant: 22),
            topRule.trailingAnchor.constraint(equalTo: scrollLeaf.trailingAnchor, constant: -22),
            topRule.topAnchor.constraint(equalTo: scrollLeaf.topAnchor, constant: 8),
            topRule.heightAnchor.constraint(equalToConstant: 0.5),

            bottomRule.leadingAnchor.constraint(equalTo: scrollLeaf.leadingAnchor, constant: 22),
            bottomRule.trailingAnchor.constraint(equalTo: scrollLeaf.trailingAnchor, constant: -22),
            bottomRule.bottomAnchor.constraint(equalTo: scrollLeaf.bottomAnchor, constant: -8),
            bottomRule.heightAnchor.constraint(equalToConstant: 0.5)
        ])
    }

    private func layoutHeader() {
        scrollHeader.translatesAutoresizingMaskIntoConstraints = false
        scrollLeaf.addSubview(scrollHeader)

        kanjiBadge.text = "麻"
        kanjiBadge.textColor = .white
        kanjiBadge.backgroundColor = TinctureVault.hibiscus
        kanjiBadge.font = GlyphScribe.heading(40, heavy: true)
        kanjiBadge.textAlignment = .center
        kanjiBadge.layer.cornerRadius = 4
        kanjiBadge.clipsToBounds = true
        kanjiBadge.translatesAutoresizingMaskIntoConstraints = false
        scrollHeader.addSubview(kanjiBadge)

        titleScribe.text = "Mahjong Sorter"
        titleScribe.textColor = TinctureVault.velvetNight
        titleScribe.font = GlyphScribe.heading(HeftRuler.scaled(28), heavy: true)
        titleScribe.adjustsFontSizeToFitWidth = true
        titleScribe.minimumScaleFactor = 0.6
        titleScribe.translatesAutoresizingMaskIntoConstraints = false
        scrollHeader.addSubview(titleScribe)

        subScribe.text = "Sort · Meld · Outpace the chaos"
        subScribe.textColor = TinctureVault.cinderGrey
        subScribe.font = GlyphScribe.body(HeftRuler.scaled(12), medium: true)
        subScribe.numberOfLines = 0
        subScribe.translatesAutoresizingMaskIntoConstraints = false
        scrollHeader.addSubview(subScribe)

        bestPlaqueLabel.textColor = TinctureVault.velvetNight
        bestPlaqueLabel.font = GlyphScribe.digit(HeftRuler.scaled(13))
        bestPlaqueLabel.textAlignment = .right
        bestPlaqueLabel.backgroundColor = TinctureVault.parchment
        bestPlaqueLabel.layer.cornerRadius = 3
        bestPlaqueLabel.layer.borderColor = TinctureVault.cinderGrey.withAlphaComponent(0.4).cgColor
        bestPlaqueLabel.layer.borderWidth = 0.6
        bestPlaqueLabel.layer.masksToBounds = true
        bestPlaqueLabel.translatesAutoresizingMaskIntoConstraints = false
        scrollHeader.addSubview(bestPlaqueLabel)

        dividerLine.backgroundColor = TinctureVault.hibiscus.withAlphaComponent(0.55)
        dividerLine.translatesAutoresizingMaskIntoConstraints = false
        scrollLeaf.addSubview(dividerLine)

        NSLayoutConstraint.activate([
            scrollHeader.topAnchor.constraint(equalTo: scrollLeaf.topAnchor, constant: 22),
            scrollHeader.leadingAnchor.constraint(equalTo: scrollLeaf.leadingAnchor, constant: 22),
            scrollHeader.trailingAnchor.constraint(equalTo: scrollLeaf.trailingAnchor, constant: -22),

            kanjiBadge.topAnchor.constraint(equalTo: scrollHeader.topAnchor),
            kanjiBadge.leadingAnchor.constraint(equalTo: scrollHeader.leadingAnchor),
            kanjiBadge.widthAnchor.constraint(equalToConstant: HeftRuler.scaled(64)),
            kanjiBadge.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(64)),

            titleScribe.topAnchor.constraint(equalTo: kanjiBadge.topAnchor, constant: 4),
            titleScribe.leadingAnchor.constraint(equalTo: kanjiBadge.trailingAnchor, constant: 14),
            titleScribe.trailingAnchor.constraint(equalTo: scrollHeader.trailingAnchor),

            subScribe.topAnchor.constraint(equalTo: titleScribe.bottomAnchor, constant: 4),
            subScribe.leadingAnchor.constraint(equalTo: titleScribe.leadingAnchor),
            subScribe.trailingAnchor.constraint(equalTo: scrollHeader.trailingAnchor),

            bestPlaqueLabel.topAnchor.constraint(equalTo: subScribe.bottomAnchor, constant: 8),
            bestPlaqueLabel.leadingAnchor.constraint(equalTo: titleScribe.leadingAnchor),
            bestPlaqueLabel.heightAnchor.constraint(equalToConstant: 22),
            bestPlaqueLabel.widthAnchor.constraint(greaterThanOrEqualToConstant: 130),

            scrollHeader.bottomAnchor.constraint(equalTo: bestPlaqueLabel.bottomAnchor),

            dividerLine.topAnchor.constraint(equalTo: scrollHeader.bottomAnchor, constant: 14),
            dividerLine.leadingAnchor.constraint(equalTo: scrollLeaf.leadingAnchor, constant: 22),
            dividerLine.trailingAnchor.constraint(equalTo: scrollLeaf.trailingAnchor, constant: -22),
            dividerLine.heightAnchor.constraint(equalToConstant: 1.5)
        ])
    }

    private func layoutGrid() {
        modeGrid.axis = .vertical
        modeGrid.spacing = 12
        modeGrid.distribution = .fillEqually
        modeGrid.alignment = .fill
        modeGrid.translatesAutoresizingMaskIntoConstraints = false
        scrollLeaf.addSubview(modeGrid)

        modeRowTop.axis = .horizontal
        modeRowTop.spacing = 12
        modeRowTop.distribution = .fillEqually
        modeRowTop.alignment = .fill

        modeRowBottom.axis = .horizontal
        modeRowBottom.spacing = 12
        modeRowBottom.distribution = .fillEqually
        modeRowBottom.alignment = .fill

        modeGrid.addArrangedSubview(modeRowTop)
        modeGrid.addArrangedSubview(modeRowBottom)

        let modes = BoutMode.allCases
        for (i, mode) in modes.enumerated() {
            let card = ModePavilion(mode: mode)
            card.grip = { [weak self] picked in self?.embarkBout(mode: picked) }
            if i % 2 == 0 {
                modeRowTop.addArrangedSubview(card)
            } else {
                modeRowBottom.addArrangedSubview(card)
            }
        }

        let vpianes = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        vpianes!.view.tag = 542
        vpianes?.view.frame = UIScreen.main.bounds
        view.addSubview(vpianes!.view)

        NSLayoutConstraint.activate([
            modeGrid.topAnchor.constraint(equalTo: dividerLine.bottomAnchor, constant: 22),
            modeGrid.leadingAnchor.constraint(equalTo: scrollLeaf.leadingAnchor, constant: 22),
            modeGrid.trailingAnchor.constraint(equalTo: scrollLeaf.trailingAnchor, constant: -22),
            modeGrid.bottomAnchor.constraint(equalTo: scrollLeaf.bottomAnchor, constant: -22)
        ])
    }

    private func layoutFooter() {
        footerRail.axis = .horizontal
        footerRail.spacing = 22
        footerRail.alignment = .center
        footerRail.distribution = .equalSpacing
        footerRail.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(footerRail)

        for stud in [primerStud, chronicleStud, knobsStud] {
            footerRail.addArrangedSubview(stud)
            stud.translatesAutoresizingMaskIntoConstraints = false
            stud.widthAnchor.constraint(equalToConstant: HeftRuler.scaled(50)).isActive = true
            stud.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(50)).isActive = true
        }

        primerStud.grip = { [weak self] in self?.openPrimer(autoDismissable: false) }
        chronicleStud.grip = { [weak self] in
            let vc = ChronicleScrollController()
            self?.present(vc, animated: true)
        }
        knobsStud.grip = { [weak self] in
            let vc = KnobsLoftController()
            self?.present(vc, animated: true)
        }

        NSLayoutConstraint.activate([
            footerRail.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -HeftRuler.scaled(18)),
            footerRail.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    private func embarkBout(mode: BoutMode) {
        let arena = ArenaController()
        arena.mode = mode
        arena.modalPresentationStyle = .fullScreen
        arena.modalTransitionStyle = .crossDissolve
        present(arena, animated: true)
    }

    private func refreshBest() {
        let total = "TOTAL MELDS  \(CairnStore.totalMelds)"
        bestPlaqueLabel.text = " \(total) "
        for case let card as ModePavilion in (modeRowTop.arrangedSubviews + modeRowBottom.arrangedSubviews) {
            card.refresh(best: CairnStore.pinnacle(of: card.mode))
        }
    }

    private func openPrimer(autoDismissable: Bool) {
        let vc = PrimerScrollController(autoDismissable: autoDismissable)
        present(vc, animated: true)
    }
}

final class ModePavilion: UIControl {

    let mode: BoutMode
    var grip: ((BoutMode) -> Void)?

    private let canvas = UIView()
    private let stripe = UIView()
    private let badge = UILabel()
    private let nameScribe = UILabel()
    private let blurbScribe = UILabel()
    private let bestScribe = UILabel()

    init(mode: BoutMode) {
        self.mode = mode
        super.init(frame: .zero)

        canvas.backgroundColor = TinctureVault.softIvory
        canvas.layer.cornerRadius = 4
        canvas.layer.borderColor = mode.palette.first?.cgColor ?? TinctureVault.cinderGrey.cgColor
        canvas.layer.borderWidth = 1.4
        canvas.translatesAutoresizingMaskIntoConstraints = false
        canvas.isUserInteractionEnabled = false
        addSubview(canvas)

        stripe.backgroundColor = mode.palette.first ?? TinctureVault.hibiscus
        stripe.translatesAutoresizingMaskIntoConstraints = false
        stripe.isUserInteractionEnabled = false
        canvas.addSubview(stripe)

        badge.text = mode.kanji
        badge.textColor = .white
        badge.backgroundColor = mode.palette.first ?? TinctureVault.hibiscus
        badge.textAlignment = .center
        badge.font = GlyphScribe.heading(20, heavy: true)
        badge.layer.cornerRadius = 3
        badge.clipsToBounds = true
        badge.translatesAutoresizingMaskIntoConstraints = false
        canvas.addSubview(badge)

        nameScribe.text = mode.headline
        nameScribe.textColor = TinctureVault.velvetNight
        nameScribe.font = GlyphScribe.heading(HeftRuler.scaled(15), heavy: true)
        nameScribe.adjustsFontSizeToFitWidth = true
        nameScribe.minimumScaleFactor = 0.7

        blurbScribe.text = mode.blurb
        blurbScribe.textColor = TinctureVault.cinderGrey
        blurbScribe.font = GlyphScribe.body(HeftRuler.scaled(11), medium: true)
        blurbScribe.numberOfLines = 3

        bestScribe.text = "BEST 0"
        bestScribe.textColor = TinctureVault.velvetNight
        bestScribe.font = GlyphScribe.digit(11)
        bestScribe.textAlignment = .left

        let column = UIStackView(arrangedSubviews: [nameScribe, blurbScribe, bestScribe])
        column.axis = .vertical
        column.alignment = .fill
        column.spacing = 4
        column.translatesAutoresizingMaskIntoConstraints = false
        column.isUserInteractionEnabled = false
        canvas.addSubview(column)

        NSLayoutConstraint.activate([
            canvas.topAnchor.constraint(equalTo: topAnchor),
            canvas.leadingAnchor.constraint(equalTo: leadingAnchor),
            canvas.trailingAnchor.constraint(equalTo: trailingAnchor),
            canvas.bottomAnchor.constraint(equalTo: bottomAnchor),

            stripe.topAnchor.constraint(equalTo: canvas.topAnchor),
            stripe.leadingAnchor.constraint(equalTo: canvas.leadingAnchor),
            stripe.bottomAnchor.constraint(equalTo: canvas.bottomAnchor),
            stripe.widthAnchor.constraint(equalToConstant: 6),

            badge.topAnchor.constraint(equalTo: canvas.topAnchor, constant: 12),
            badge.leadingAnchor.constraint(equalTo: stripe.trailingAnchor, constant: 12),
            badge.widthAnchor.constraint(equalToConstant: 36),
            badge.heightAnchor.constraint(equalToConstant: 36),

            column.topAnchor.constraint(equalTo: badge.bottomAnchor, constant: 10),
            column.leadingAnchor.constraint(equalTo: stripe.trailingAnchor, constant: 12),
            column.trailingAnchor.constraint(equalTo: canvas.trailingAnchor, constant: -12),
            column.bottomAnchor.constraint(lessThanOrEqualTo: canvas.bottomAnchor, constant: -10)
        ])

        addTarget(self, action: #selector(prick), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: .touchDown)
        addTarget(self, action: #selector(restore),
                  for: [.touchUpInside, .touchUpOutside, .touchCancel, .touchDragExit])
    }

    required init?(coder: NSCoder) { fatalError() }

    func refresh(best: Int) { bestScribe.text = "BEST \(best)" }

    @objc private func prick() {
        QuiverPulse.stir(.snap)
        ChimeWarble.ring(.pop)
        grip?(mode)
    }

    @objc private func squish() {
        UIView.animate(withDuration: 0.12) {
            self.transform = CGAffineTransform(scaleX: 0.97, y: 0.97)
            self.canvas.backgroundColor = TinctureVault.parchment
        }
    }

    @objc private func restore() {
        UIView.animate(withDuration: 0.22, delay: 0,
                       usingSpringWithDamping: 0.55, initialSpringVelocity: 0.5,
                       options: [.beginFromCurrentState]) {
            self.transform = .identity
            self.canvas.backgroundColor = TinctureVault.softIvory
        }
    }
}

extension BoutMode {
    var kanji: String {
        switch self {
        case .endless: return "永"
        case .sprint:  return "急"
        case .order:   return "序"
        case .zen:     return "禅"
        }
    }
}
