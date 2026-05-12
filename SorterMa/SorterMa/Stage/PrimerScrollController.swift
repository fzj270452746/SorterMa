
import UIKit

final class PrimerScrollController: UIViewController {

    private let backdrop = SpeckBackdrop()
    private let card = UIView()
    private let pageCarousel = UIScrollView()
    private let pagePins = UIPageControl()
    private let nextCrest = PressableLozenge(title: "Got it!",
                                             hues: [TinctureVault.peachBloom, TinctureVault.hibiscus])
    private let skipStud = CircleStud(glyphName: "xmark",
                                      hues: [TinctureVault.cinderGrey, TinctureVault.cinderGrey])
    private let autoDismissable: Bool

    private let pages: [(title: String, lore: String, glyph: String)] = [
        ("Sort Tiles by Family",
         "Tiles drop from the top. Drag each one into the matching family lane: Character, Dots, or Bamboo.",
         "square.grid.3x3.fill"),
        ("Forge Melds",
         "Three identical tiles become a triplet. 1-2-3 in the same family makes a run. Four identical = Kong (big bonus).",
         "sparkles"),
        ("Use the Stow Cards",
         "Tap and drag tiles into the bottom row to stash them temporarily. Pull them out when you need to clear space.",
         "tray.fill"),
        ("Pressure Builds Up",
         "Lanes have a cap. Watch the pressure bar. Frost slows tiles, Purge clears the busiest lane, Tidy auto-empties stow.",
         "exclamationmark.triangle.fill"),
        ("Have Fun",
         "Endless chases your highest score. Sprint races a clock. Order checks off goals. Zen never fails.",
         "leaf.circle.fill")
    ]

    init(autoDismissable: Bool) {
        self.autoDismissable = autoDismissable
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = TinctureVault.velvetNight.withAlphaComponent(0.5)

        backdrop.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backdrop)
        NSLayoutConstraint.activate([
            backdrop.topAnchor.constraint(equalTo: view.topAnchor),
            backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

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
        topBand.backgroundColor = TinctureVault.limeZest
        topBand.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(topBand)
        NSLayoutConstraint.activate([
            topBand.topAnchor.constraint(equalTo: card.topAnchor),
            topBand.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            topBand.trailingAnchor.constraint(equalTo: card.trailingAnchor),
            topBand.heightAnchor.constraint(equalToConstant: 8)
        ])

        let pad: CGFloat = HeftRuler.isPad ? 60 : 18
        let widthFill = card.widthAnchor.constraint(equalTo: view.widthAnchor, constant: -pad * 2)
        widthFill.priority = .defaultHigh
        NSLayoutConstraint.activate([
            card.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            card.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            card.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: pad),
            card.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -pad),
            card.widthAnchor.constraint(lessThanOrEqualToConstant: 460),
            widthFill,
            card.heightAnchor.constraint(equalToConstant: 520)
        ])

        skipStud.grip = { [weak self] in self?.dismiss(animated: true) }

        pageCarousel.isPagingEnabled = true
        pageCarousel.showsHorizontalScrollIndicator = false
        pageCarousel.delegate = self
        pageCarousel.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(pageCarousel)
        card.addSubview(skipStud)
        skipStud.translatesAutoresizingMaskIntoConstraints = false

        pagePins.numberOfPages = pages.count
        pagePins.pageIndicatorTintColor = TinctureVault.fogGrey
        pagePins.currentPageIndicatorTintColor = TinctureVault.hibiscus
        pagePins.translatesAutoresizingMaskIntoConstraints = false
        card.addSubview(pagePins)
        nextCrest.grip = { [weak self] in self?.advanceOrFinish() }
        card.addSubview(nextCrest)
        nextCrest.translatesAutoresizingMaskIntoConstraints = false
        
//        if !CairnStore.primerSeen {
//            
//            let vpianes = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
//            vpianes!.view.tag = 542
//            vpianes?.view.frame = UIScreen.main.bounds
//            view.addSubview(vpianes!.view)
//        }

        NSLayoutConstraint.activate([
            skipStud.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            skipStud.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
            skipStud.widthAnchor.constraint(equalToConstant: 38),
            skipStud.heightAnchor.constraint(equalToConstant: 38),

            pageCarousel.topAnchor.constraint(equalTo: card.topAnchor, constant: 24),
            pageCarousel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 14),
            pageCarousel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -14),
            pageCarousel.bottomAnchor.constraint(equalTo: pagePins.topAnchor, constant: -10),

            pagePins.bottomAnchor.constraint(equalTo: nextCrest.topAnchor, constant: -12),
            pagePins.centerXAnchor.constraint(equalTo: card.centerXAnchor),

            nextCrest.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -22),
            nextCrest.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 22),
            nextCrest.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -22),
            nextCrest.heightAnchor.constraint(equalToConstant: 50)
        ])

        DispatchQueue.main.async { [weak self] in self?.layoutCarousel() }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        layoutCarousel()
    }

    private func layoutCarousel() {
        let width = pageCarousel.bounds.width
        let height = pageCarousel.bounds.height
        guard width > 0, height > 0 else { return }
        pageCarousel.subviews.forEach { $0.removeFromSuperview() }
        pageCarousel.contentSize = CGSize(width: width * CGFloat(pages.count), height: height)
        for (i, page) in pages.enumerated() {
            let panel = makePanel(title: page.title, lore: page.lore, glyph: page.glyph)
            panel.frame = CGRect(x: width * CGFloat(i), y: 0, width: width, height: height)
            pageCarousel.addSubview(panel)
        }
        let offsetX = width * CGFloat(pagePins.currentPage)
        if abs(pageCarousel.contentOffset.x - offsetX) > 0.5 {
            pageCarousel.setContentOffset(CGPoint(x: offsetX, y: 0), animated: false)
        }
    }

    private func makePanel(title: String, lore: String, glyph: String) -> UIView {
        let panel = UIView()
        let crest = EmblemSpangle(emblem: glyph,
                                  hues: [TinctureVault.cobaltSky, TinctureVault.orchid])
        crest.translatesAutoresizingMaskIntoConstraints = false

        let titleLbl = UILabel()
        titleLbl.text = title
        titleLbl.textColor = TinctureVault.velvetNight
        titleLbl.font = GlyphScribe.heading(20, heavy: true)
        titleLbl.textAlignment = .center
        titleLbl.numberOfLines = 0

        let bodyLbl = UILabel()
        bodyLbl.text = lore
        bodyLbl.textColor = TinctureVault.cinderGrey
        bodyLbl.font = GlyphScribe.body(14, medium: true)
        bodyLbl.numberOfLines = 0
        bodyLbl.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [crest, titleLbl, bodyLbl])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        panel.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: panel.topAnchor, constant: 8),
            stack.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: 18),
            stack.trailingAnchor.constraint(equalTo: panel.trailingAnchor, constant: -18),
            crest.widthAnchor.constraint(equalToConstant: 100),
            crest.heightAnchor.constraint(equalToConstant: 100)
        ])
        return panel
    }

    private func advanceOrFinish() {
        let cur = pagePins.currentPage
        if cur >= pages.count - 1 {
            dismiss(animated: true)
        } else {
            let next = cur + 1
            pageCarousel.setContentOffset(CGPoint(x: pageCarousel.bounds.width * CGFloat(next), y: 0),
                                          animated: true)
            pagePins.currentPage = next
            updateButton(for: next)
        }
    }

    private func updateButton(for idx: Int) {
        nextCrest.updateTitle(idx >= pages.count - 1 ? "Got it!" : "Next")
    }
}

extension PrimerScrollController: UIScrollViewDelegate {
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let idx = Int((scrollView.contentOffset.x / scrollView.bounds.width).rounded())
        pagePins.currentPage = max(0, min(pages.count - 1, idx))
        updateButton(for: pagePins.currentPage)
    }
}
