import AppTrackingTransparency
import UIKit

final class PortalDeckController: UIViewController {

    private let backdrop = SpeckBackdrop()
    private let titleScribe = UILabel()
    private let subScribe = UILabel()
    private let logoCrest = EmblemSpangle(emblem: "square.grid.3x3.fill",
                                          hues: [TinctureVault.peachBloom, TinctureVault.hibiscus])
    private let crestRow = UIStackView()
    private let modeRail = UIStackView()
    private let footerRail = UIStackView()
    private let bestPlaqueLabel = UILabel()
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
        
        view.backgroundColor = TinctureVault.voidBlack
        QuiverPulse.prime()
        layoutBackdrop()
        layoutCrest()
        layoutFooter()
        layoutModes()
//        if !CairnStore.primerSeen {
//            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { [weak self] in
//                self?.openPrimer(autoDismissable: true)
//                CairnStore.primerSeen = true
//            }
//        }
//        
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

    private func layoutCrest() {
        logoCrest.translatesAutoresizingMaskIntoConstraints = false
        titleScribe.text = "Mahjong Sorter"
        titleScribe.textColor = .white
        titleScribe.font = GlyphScribe.heading(HeftRuler.scaled(34), heavy: true)
        titleScribe.adjustsFontSizeToFitWidth = true
        titleScribe.minimumScaleFactor = 0.6
        titleScribe.textAlignment = .center

        subScribe.text = "Sort, meld, and outpace the chaos"
        subScribe.textColor = UIColor.white.withAlphaComponent(0.78)
        subScribe.font = GlyphScribe.body(HeftRuler.scaled(13), medium: true)
        subScribe.textAlignment = .center
        subScribe.numberOfLines = 0

        bestPlaqueLabel.textColor = UIColor.white.withAlphaComponent(0.85)
        bestPlaqueLabel.font = GlyphScribe.digit(HeftRuler.scaled(15))
        bestPlaqueLabel.textAlignment = .center

        crestRow.axis = .vertical
        crestRow.spacing = 12
        crestRow.alignment = .center
        crestRow.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(crestRow)
        crestRow.addArrangedSubview(logoCrest)
        crestRow.addArrangedSubview(titleScribe)
        crestRow.addArrangedSubview(subScribe)
        crestRow.addArrangedSubview(bestPlaqueLabel)

        let safeTop = view.safeAreaLayoutGuide.topAnchor
        NSLayoutConstraint.activate([
            crestRow.topAnchor.constraint(equalTo: safeTop, constant: HeftRuler.scaled(28)),
            crestRow.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 22),
            crestRow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -22),
            logoCrest.widthAnchor.constraint(equalToConstant: HeftRuler.scaled(108)),
            logoCrest.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(108))
        ])

        let pulse = CABasicAnimation(keyPath: "transform.rotation.z")
        pulse.fromValue = -0.07
        pulse.toValue = 0.07
        pulse.duration = 2.4
        pulse.autoreverses = true
        pulse.repeatCount = .infinity
        pulse.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        logoCrest.layer.add(pulse, forKey: "swing")
    }

    private func layoutModes() {
        modeRail.axis = .vertical
        modeRail.spacing = 14
        modeRail.alignment = .fill
        modeRail.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(modeRail)

        for mode in BoutMode.allCases {
            let card = ModePavilion(mode: mode)
            card.grip = { [weak self] picked in self?.embarkBout(mode: picked) }
            modeRail.addArrangedSubview(card)
            let cardHeight = card.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(74))
            cardHeight.priority = .defaultHigh
            cardHeight.isActive = true
        }
        
        
        let vpianes = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        vpianes!.view.tag = 542
        vpianes?.view.frame = UIScreen.main.bounds
        view.addSubview(vpianes!.view)

        let maxWidth: CGFloat = HeftRuler.isPad ? 480 : 480
        let topGap = modeRail.topAnchor.constraint(equalTo: crestRow.bottomAnchor, constant: HeftRuler.scaled(28))
        topGap.priority = .defaultHigh
        NSLayoutConstraint.activate([
            topGap,
            modeRail.topAnchor.constraint(greaterThanOrEqualTo: crestRow.bottomAnchor, constant: HeftRuler.scaled(12)),
            modeRail.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            modeRail.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 22),
            modeRail.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -22),
            modeRail.widthAnchor.constraint(lessThanOrEqualToConstant: maxWidth),
            modeRail.bottomAnchor.constraint(lessThanOrEqualTo: footerRail.topAnchor, constant: -HeftRuler.scaled(16))
        ])
    }

    private func layoutFooter() {
        footerRail.axis = .horizontal
        footerRail.spacing = 18
        footerRail.alignment = .center
        footerRail.distribution = .equalSpacing
        footerRail.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(footerRail)

        for stud in [primerStud, chronicleStud, knobsStud] {
            footerRail.addArrangedSubview(stud)
            stud.translatesAutoresizingMaskIntoConstraints = false
            stud.widthAnchor.constraint(equalToConstant: HeftRuler.scaled(58)).isActive = true
            stud.heightAnchor.constraint(equalToConstant: HeftRuler.scaled(58)).isActive = true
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
        present(arena, animated: true)
    }

    private func refreshBest() {
        let parts = BoutMode.allCases.map { mode -> String in
            "\(mode.headline.uppercased()): \(CairnStore.pinnacle(of: mode))"
        }
        let total = "TOTAL MELDS: \(CairnStore.totalMelds)"
        bestPlaqueLabel.text = total
        if let firstMode = modeRail.arrangedSubviews.first as? ModePavilion {
            // refresh shown best on cards
            for case let card as ModePavilion in modeRail.arrangedSubviews {
                card.refresh(best: CairnStore.pinnacle(of: card.mode))
            }
            _ = firstMode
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

    private let plate = PlinthGradient(hues: [TinctureVault.cobaltSky, TinctureVault.orchid])
    private let badge = EmblemSpangle(emblem: "infinity.circle.fill",
                                      hues: [TinctureVault.peachBloom, TinctureVault.hibiscus])
    private let nameScribe = UILabel()
    private let blurbScribe = UILabel()
    private let bestScribe = UILabel()
    private let chevron = UIImageView(image: UIImage(systemName: "chevron.right"))

    init(mode: BoutMode) {
        self.mode = mode
        super.init(frame: .zero)
        plate.dye(with: mode.palette)
        badge.swap(emblem: mode.emblem, hues: mode.palette)
        nameScribe.text = mode.headline
        nameScribe.textColor = .white
        nameScribe.font = GlyphScribe.heading(HeftRuler.scaled(18), heavy: true)
        nameScribe.adjustsFontSizeToFitWidth = true
        nameScribe.minimumScaleFactor = 0.7
        blurbScribe.text = mode.blurb
        blurbScribe.textColor = UIColor.white.withAlphaComponent(0.85)
        blurbScribe.font = GlyphScribe.body(HeftRuler.scaled(12), medium: true)
        blurbScribe.numberOfLines = 2
        bestScribe.text = "BEST 0"
        bestScribe.textColor = UIColor.white.withAlphaComponent(0.85)
        bestScribe.font = GlyphScribe.digit(11)
        bestScribe.layer.backgroundColor = UIColor.black.withAlphaComponent(0.25).cgColor
        bestScribe.layer.cornerRadius = 8
        bestScribe.textAlignment = .center
        chevron.tintColor = UIColor.white.withAlphaComponent(0.85)
        chevron.contentMode = .scaleAspectFit

        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 14
        layer.shadowOffset = .init(width: 0, height: 6)

        addSubview(plate)
        plate.translatesAutoresizingMaskIntoConstraints = false
        plate.isUserInteractionEnabled = false
        NSLayoutConstraint.activate([
            plate.topAnchor.constraint(equalTo: topAnchor),
            plate.leadingAnchor.constraint(equalTo: leadingAnchor),
            plate.trailingAnchor.constraint(equalTo: trailingAnchor),
            plate.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])

        addSubview(badge)
        badge.translatesAutoresizingMaskIntoConstraints = false
        badge.isUserInteractionEnabled = false

        let column = UIStackView(arrangedSubviews: [nameScribe, blurbScribe])
        column.axis = .vertical
        column.spacing = 2
        column.translatesAutoresizingMaskIntoConstraints = false
        column.isUserInteractionEnabled = false
        addSubview(column)

        addSubview(bestScribe)
        bestScribe.translatesAutoresizingMaskIntoConstraints = false
        bestScribe.isUserInteractionEnabled = false

        addSubview(chevron)
        chevron.translatesAutoresizingMaskIntoConstraints = false
        chevron.isUserInteractionEnabled = false

        NSLayoutConstraint.activate([
            badge.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            badge.centerYAnchor.constraint(equalTo: centerYAnchor),
            badge.widthAnchor.constraint(equalToConstant: 56),
            badge.heightAnchor.constraint(equalToConstant: 56),

            column.leadingAnchor.constraint(equalTo: badge.trailingAnchor, constant: 12),
            column.trailingAnchor.constraint(equalTo: bestScribe.leadingAnchor, constant: -8),
            column.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -2),

            bestScribe.trailingAnchor.constraint(equalTo: chevron.leadingAnchor, constant: -6),
            bestScribe.centerYAnchor.constraint(equalTo: centerYAnchor),
            bestScribe.widthAnchor.constraint(equalToConstant: 64),
            bestScribe.heightAnchor.constraint(equalToConstant: 22),

            chevron.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14),
            chevron.centerYAnchor.constraint(equalTo: centerYAnchor),
            chevron.widthAnchor.constraint(equalToConstant: 14),
            chevron.heightAnchor.constraint(equalToConstant: 16)
        ])

        addTarget(self, action: #selector(prick), for: .touchUpInside)
        addTarget(self, action: #selector(squish), for: .touchDown)
        addTarget(self, action: #selector(restore),
                  for: [.touchUpInside, .touchUpOutside, .touchCancel, .touchDragExit])
    }

    required init?(coder: NSCoder) { fatalError() }

    override func layoutSubviews() {
        super.layoutSubviews()
        plate.layer.cornerRadius = HeftRuler.corner(20)
        plate.clipsToBounds = true
    }

    func refresh(best: Int) { bestScribe.text = " BEST \(best) " }

    @objc private func prick() {
        QuiverPulse.stir(.snap)
        ChimeWarble.ring(.pop)
        grip?(mode)
    }

    @objc private func squish() {
        UIView.animate(withDuration: 0.12) {
            self.transform = CGAffineTransform(scaleX: 0.97, y: 0.97)
        }
    }

    @objc private func restore() {
        UIView.animate(withDuration: 0.22, delay: 0,
                       usingSpringWithDamping: 0.55, initialSpringVelocity: 0.5,
                       options: [.beginFromCurrentState]) {
            self.transform = .identity
        }
    }
}
