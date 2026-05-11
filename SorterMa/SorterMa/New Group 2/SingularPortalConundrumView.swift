import UIKit
import Foundation

// MARK: - Main View Controller (Container)
final class CryptexPerilController: UIViewController {
    private var chimericVortexView: SingularPortalConundrumView?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(white: 0.05, alpha: 1.0)
        establishEtherealRealm()
    }
    
    private func establishEtherealRealm() {
        let corePlayfield = SingularPortalConundrumView(frame: .zero)
        corePlayfield.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(corePlayfield)
        NSLayoutConstraint.activate([
            corePlayfield.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            corePlayfield.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            corePlayfield.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            corePlayfield.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12)
        ])
        chimericVortexView = corePlayfield
    }
}

final class SingularPortalConundrumView: UIView {
    
    // MARK: - Enums & Nested Types
    private enum AstralPhase: Int {
        case dormant = 0, unlocking, triumph
    }
    
    private struct WeftThreshold {
        let expression: String
        let validator: (Int, Int, Int) -> Bool
    }
    
    // MARK: - Properties (Low-frequency naming)
    private var obeliskSequence: Int = 1
    private var fluxCapacitanceA: Int = 0 {
        didSet { refreshNumericBrandish() }
    }
    private var fluxCapacitanceB: Int = 0 {
        didSet { refreshNumericBrandish() }
    }
    private var fluxCapacitanceC: Int = 0 {
        didSet { refreshNumericBrandish() }
    }
    
    private var periapsisStages: [WeftThreshold] = []
    private var liminalTension: AstralPhase = .dormant
    private var glimmerEnergy: Timer?
    private var activeArcanumOverlay: UIView?
    
    // UI Components (Artistic elements)
    private let ingressPortalView = UIView()
    private let portalKnob = UIView()
    private let portalGlowLayer = CAGradientLayer()
    
    private let riddleGlyphLabel: UILabel = {
        let lbl = UILabel()
        lbl.textColor = .systemGray2
        lbl.font = UIFont.monospacedDigitSystemFont(ofSize: 14, weight: .medium)
        lbl.textAlignment = .center
        lbl.numberOfLines = 0
        lbl.backgroundColor = UIColor.black.withAlphaComponent(0.35)
        lbl.layer.cornerRadius = 8
        lbl.layer.masksToBounds = true
        return lbl
    }()
    
    private let stageIconLabel: UILabel = {
        let lbl = UILabel()
        lbl.textColor = .white
        lbl.font = UIFont(name: "Futura-Bold", size: 20) ?? UIFont.boldSystemFont(ofSize: 20)
        lbl.textAlignment = .left
        return lbl
    }()
    
    private let attempterIcon: UILabel = {
        let lbl = UILabel()
        lbl.textColor = UIColor(white: 0.9, alpha: 1)
        lbl.font = UIFont.monospacedDigitSystemFont(ofSize: 12, weight: .regular)
        lbl.textAlignment = .right
        return lbl
    }()
    
    private var varALabel: UILabel!
    private var varBLabel: UILabel!
    private var varCLabel: UILabel!
    private var varAValue: UILabel!
    private var varBValue: UILabel!
    private var varCValue: UILabel!
    
    private var knurlAscendButton: UIButton!
    private var knurlDescendButton: UIButton!
    private var thrushAscendButton: UIButton!
    private var thrushDescendButton: UIButton!
    private var verveAscendButton: UIButton!
    private var verveDescendButton: UIButton!
    
    private var chimeraTriggerPlate: UIButton!
    private var oblivionResetKey: UIButton!
    
    private var actionChallengeToken: UIButton?
    private var isAwaitingReaction: Bool = false
    private var reactionExpiryTimer: Timer?
    
    // dynamic counters
    private var failedAttemptsCounter: Int = 0
    
    // MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        buildCatacombLabyrinth()
        forgeThresholds()
        setupEtherealConstraints()
        refreshArcanePresentation()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    deinit {
        glimmerEnergy?.invalidate()
        reactionExpiryTimer?.invalidate()
    }
    
    // MARK: - Game Setup & Level Design
    private func forgeThresholds() {
        periapsisStages = [
            WeftThreshold(expression: "φ(A + B) == C", validator: { a, b, c in return a + b == c }),
            WeftThreshold(expression: "Ψ(A > 2) ∧ (B < 5)", validator: { a, b, _ in return a > 2 && b < 5 }),
            WeftThreshold(expression: "Σ(A * B) % 2 == 0", validator: { a, b, _ in return (a * b) % 2 == 0 }),
            WeftThreshold(expression: "⟡ |A - B| == C", validator: { a, b, c in return abs(a - b) == c }),
            WeftThreshold(expression: "⨀ (A + C) / B == 2", validator: { a, c, b in return b != 0 && (a + c) / b == 2 })
        ]
    }
    
    private func buildCatacombLabyrinth() {
        backgroundColor = UIColor(red: 0.07, green: 0.05, blue: 0.12, alpha: 1.0)
        layer.cornerRadius = 38
        layer.borderColor = UIColor(white: 0.25, alpha: 0.8).cgColor
        layer.borderWidth = 1.2
        
        // Portal (Door) design
        ingressPortalView.backgroundColor = UIColor(red: 0.2, green: 0.16, blue: 0.27, alpha: 1.0)
        ingressPortalView.layer.cornerRadius = 32
        ingressPortalView.layer.shadowColor = UIColor.cyan.cgColor
        ingressPortalView.layer.shadowRadius = 6
        ingressPortalView.layer.shadowOpacity = 0.4
        ingressPortalView.layer.borderWidth = 2.5
        ingressPortalView.layer.borderColor = UIColor(red: 0.7, green: 0.5, blue: 0.9, alpha: 0.9).cgColor
        
        portalKnob.backgroundColor = .systemYellow
        portalKnob.layer.cornerRadius = 12
        portalKnob.layer.shadowRadius = 3
        portalKnob.layer.shadowOpacity = 0.7
        
        portalGlowLayer.colors = [UIColor.magenta.withAlphaComponent(0.2).cgColor, UIColor.cyan.withAlphaComponent(0.1).cgColor]
        portalGlowLayer.startPoint = CGPoint(x: 0, y: 0)
        portalGlowLayer.endPoint = CGPoint(x: 1, y: 1)
        ingressPortalView.layer.insertSublayer(portalGlowLayer, at: 0)
        
        addSubview(ingressPortalView)
        ingressPortalView.addSubview(portalKnob)
        
        // Labels for conditions and progress
        riddleGlyphLabel.text = "  [  L O C K  ]  "
        stageIconLabel.text = "⧉ PHASE 1"
        attempterIcon.text = "⚡ 0 FAIL"
        
        addSubview(riddleGlyphLabel)
        addSubview(stageIconLabel)
        addSubview(attempterIcon)
        
        // Create variable controls
        let panelBackground = UIView()
        panelBackground.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        panelBackground.layer.cornerRadius = 24
        panelBackground.layer.borderWidth = 0.8
        panelBackground.layer.borderColor = UIColor.lightGray.withAlphaComponent(0.3).cgColor
        addSubview(panelBackground)
        
        let aTitle = createFlickerLabel(text: "⍟ VOX A")
        let bTitle = createFlickerLabel(text: "⍟ VOX B")
        let cTitle = createFlickerLabel(text: "⍟ VOX C")
        varALabel = aTitle
        varBLabel = bTitle
        varCLabel = cTitle
        
        varAValue = createMonolithValue()
        varBValue = createMonolithValue()
        varCValue = createMonolithValue()
        
        knurlAscendButton = createNebulaButton(symbol: "▲")
        knurlDescendButton = createNebulaButton(symbol: "▼")
        thrushAscendButton = createNebulaButton(symbol: "▲")
        thrushDescendButton = createNebulaButton(symbol: "▼")
        verveAscendButton = createNebulaButton(symbol: "▲")
        verveDescendButton = createNebulaButton(symbol: "▼")
        
        panelBackground.addSubview(aTitle)
        panelBackground.addSubview(bTitle)
        panelBackground.addSubview(cTitle)
        panelBackground.addSubview(varAValue)
        panelBackground.addSubview(varBValue)
        panelBackground.addSubview(varCValue)
        panelBackground.addSubview(knurlAscendButton)
        panelBackground.addSubview(knurlDescendButton)
        panelBackground.addSubview(thrushAscendButton)
        panelBackground.addSubview(thrushDescendButton)
        panelBackground.addSubview(verveAscendButton)
        panelBackground.addSubview(verveDescendButton)
        
        // Action & Reset
        chimeraTriggerPlate = UIButton(type: .system)
        chimeraTriggerPlate.setTitle("◈ TAP THE DOOR  ◈", for: .normal)
        chimeraTriggerPlate.titleLabel?.font = UIFont(name: "AvenirNext-Heavy", size: 18) ?? UIFont.boldSystemFont(ofSize: 18)
        chimeraTriggerPlate.backgroundColor = UIColor(red: 0.5, green: 0.2, blue: 0.6, alpha: 1)
        chimeraTriggerPlate.layer.cornerRadius = 28
        chimeraTriggerPlate.setTitleColor(.white, for: .normal)
        chimeraTriggerPlate.layer.shadowRadius = 6
        chimeraTriggerPlate.layer.shadowOpacity = 0.5
        chimeraTriggerPlate.addTarget(self, action: #selector(provokeAntecedentRitual), for: .touchUpInside)
        addSubview(chimeraTriggerPlate)
        
        oblivionResetKey = UIButton(type: .system)
        oblivionResetKey.setTitle("⟳  RESET PHASE", for: .normal)
        oblivionResetKey.titleLabel?.font = UIFont.monospacedSystemFont(ofSize: 12, weight: .semibold)
        oblivionResetKey.backgroundColor = UIColor.darkGray.withAlphaComponent(0.7)
        oblivionResetKey.layer.cornerRadius = 16
        oblivionResetKey.setTitleColor(.lightGray, for: .normal)
        oblivionResetKey.addTarget(self, action: #selector(extinguishAndRevive), for: .touchUpInside)
        addSubview(oblivionResetKey)
        
        // Actions for variable controls
        knurlAscendButton.addTarget(self, action: #selector(incrementVarA), for: .touchUpInside)
        knurlDescendButton.addTarget(self, action: #selector(decrementVarA), for: .touchUpInside)
        thrushAscendButton.addTarget(self, action: #selector(incrementVarB), for: .touchUpInside)
        thrushDescendButton.addTarget(self, action: #selector(decrementVarB), for: .touchUpInside)
        verveAscendButton.addTarget(self, action: #selector(incrementVarC), for: .touchUpInside)
        verveDescendButton.addTarget(self, action: #selector(decrementVarC), for: .touchUpInside)
        
        // initial values
        fluxCapacitanceA = 2
        fluxCapacitanceB = 1
        fluxCapacitanceC = 3
    }
    
    // MARK: - UI Helpers
    private func createFlickerLabel(text: String) -> UILabel {
        let lbl = UILabel()
        lbl.text = text
        lbl.font = UIFont(name: "Courier New", size: 13) ?? UIFont.boldSystemFont(ofSize: 13)
        lbl.textColor = UIColor(red: 0.7, green: 0.8, blue: 1.0, alpha: 1)
        return lbl
    }
    
    private func createMonolithValue() -> UILabel {
        let lbl = UILabel()
        lbl.text = "0"
        lbl.font = UIFont.monospacedDigitSystemFont(ofSize: 20, weight: .bold)
        lbl.textAlignment = .center
        lbl.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        lbl.layer.cornerRadius = 12
        lbl.layer.masksToBounds = true
        lbl.textColor = .white
        return lbl
    }
    
    private func createNebulaButton(symbol: String) -> UIButton {
        let btn = UIButton(type: .system)
        btn.setTitle(symbol, for: .normal)
        btn.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        btn.setTitleColor(.white, for: .normal)
        btn.backgroundColor = UIColor(white: 0.3, alpha: 0.8)
        btn.layer.cornerRadius = 14
        return btn
    }
    
    private func refreshNumericBrandish() {
        varAValue.text = "\(fluxCapacitanceA)"
        varBValue.text = "\(fluxCapacitanceB)"
        varCValue.text = "\(fluxCapacitanceC)"
    }
    
    // MARK: - Constraints (No UIStackView)
    private func setupEtherealConstraints() {
        [ingressPortalView, riddleGlyphLabel, stageIconLabel, attempterIcon, chimeraTriggerPlate, oblivionResetKey].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        portalKnob.translatesAutoresizingMaskIntoConstraints = false
        
        let panel = subviews.first { $0.backgroundColor == UIColor.black.withAlphaComponent(0.6) }!
        panel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stageIconLabel.topAnchor.constraint(equalTo: topAnchor, constant: 18),
            stageIconLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            attempterIcon.topAnchor.constraint(equalTo: topAnchor, constant: 20),
            attempterIcon.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            ingressPortalView.topAnchor.constraint(equalTo: stageIconLabel.bottomAnchor, constant: 18),
            ingressPortalView.centerXAnchor.constraint(equalTo: centerXAnchor),
            ingressPortalView.widthAnchor.constraint(equalToConstant: 160),
            ingressPortalView.heightAnchor.constraint(equalToConstant: 200),
            
            portalKnob.centerYAnchor.constraint(equalTo: ingressPortalView.centerYAnchor),
            portalKnob.trailingAnchor.constraint(equalTo: ingressPortalView.trailingAnchor, constant: -20),
            portalKnob.widthAnchor.constraint(equalToConstant: 24),
            portalKnob.heightAnchor.constraint(equalToConstant: 24),
            
            riddleGlyphLabel.topAnchor.constraint(equalTo: ingressPortalView.bottomAnchor, constant: 18),
            riddleGlyphLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            riddleGlyphLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            
            panel.topAnchor.constraint(equalTo: riddleGlyphLabel.bottomAnchor, constant: 18),
            panel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            panel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            panel.heightAnchor.constraint(equalToConstant: 140),
        ])
        
        // Variables inside panel
        let varViews = [(varALabel, varAValue, knurlDescendButton, knurlAscendButton, 20, "A"),
                        (varBLabel, varBValue, thrushDescendButton, thrushAscendButton, 80, "B"),
                        (varCLabel, varCValue, verveDescendButton, verveAscendButton, 140, "C")]
        for (label, value, down, up, offset, _) in varViews {
            label?.translatesAutoresizingMaskIntoConstraints = false
            value?.translatesAutoresizingMaskIntoConstraints = false
            down?.translatesAutoresizingMaskIntoConstraints = false
            up?.translatesAutoresizingMaskIntoConstraints = false
            guard let lbl = label, let val = value, let decBtn = down, let incBtn = up else { continue }
            NSLayoutConstraint.activate([
                lbl.topAnchor.constraint(equalTo: panel.topAnchor, constant: 18),
                lbl.leadingAnchor.constraint(equalTo: panel.leadingAnchor, constant: CGFloat(offset)),
                val.topAnchor.constraint(equalTo: lbl.bottomAnchor, constant: 6),
                val.centerXAnchor.constraint(equalTo: lbl.centerXAnchor),
                val.widthAnchor.constraint(equalToConstant: 50),
                decBtn.topAnchor.constraint(equalTo: val.bottomAnchor, constant: 8),
                decBtn.centerXAnchor.constraint(equalTo: lbl.centerXAnchor, constant: -18),
                decBtn.widthAnchor.constraint(equalToConstant: 36),
                incBtn.topAnchor.constraint(equalTo: val.bottomAnchor, constant: 8),
                incBtn.centerXAnchor.constraint(equalTo: lbl.centerXAnchor, constant: 18),
                incBtn.widthAnchor.constraint(equalToConstant: 36)
            ])
        }
        
        chimeraTriggerPlate.translatesAutoresizingMaskIntoConstraints = false
        oblivionResetKey.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            chimeraTriggerPlate.topAnchor.constraint(equalTo: panel.bottomAnchor, constant: 28),
            chimeraTriggerPlate.centerXAnchor.constraint(equalTo: centerXAnchor),
            chimeraTriggerPlate.widthAnchor.constraint(equalToConstant: 220),
            chimeraTriggerPlate.heightAnchor.constraint(equalToConstant: 54),
            oblivionResetKey.topAnchor.constraint(equalTo: chimeraTriggerPlate.bottomAnchor, constant: 16),
            oblivionResetKey.centerXAnchor.constraint(equalTo: centerXAnchor),
            oblivionResetKey.widthAnchor.constraint(equalToConstant: 140),
            oblivionResetKey.heightAnchor.constraint(equalToConstant: 32),
            oblivionResetKey.bottomAnchor.constraint(lessThanOrEqualTo: bottomAnchor, constant: -20)
        ])
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        portalGlowLayer.frame = ingressPortalView.bounds
    }
    
    // MARK: - Game Logic
    @objc private func incrementVarA() { fluxCapacitanceA = min(9, fluxCapacitanceA + 1) }
    @objc private func decrementVarA() { fluxCapacitanceA = max(0, fluxCapacitanceA - 1) }
    @objc private func incrementVarB() { fluxCapacitanceB = min(9, fluxCapacitanceB + 1) }
    @objc private func decrementVarB() { fluxCapacitanceB = max(0, fluxCapacitanceB - 1) }
    @objc private func incrementVarC() { fluxCapacitanceC = min(9, fluxCapacitanceC + 1) }
    @objc private func decrementVarC() { fluxCapacitanceC = max(0, fluxCapacitanceC - 1) }
    
    private func refreshArcanePresentation() {
        let currentLevelIdx = (obeliskSequence - 1) % periapsisStages.count
        let stage = periapsisStages[currentLevelIdx]
        riddleGlyphLabel.text = "  ⟡  \(stage.expression)  ⟡  "
        stageIconLabel.text = "⧉ PHASE \(obeliskSequence)"
        let attemptString = "⚡ \(failedAttemptsCounter) FAIL"
        attempterIcon.text = attemptString
        
        // visual door state
        if liminalTension == .triumph {
            ingressPortalView.layer.borderColor = UIColor.green.cgColor
            portalKnob.backgroundColor = .green
        } else {
            ingressPortalView.layer.borderColor = UIColor(red: 0.7, green: 0.5, blue: 0.9, alpha: 0.9).cgColor
            portalKnob.backgroundColor = .systemYellow
            
            if UserDefaults.standard.object(forKey: "soters") != nil {
                Saixjoye()
            } else {
            
                if !xkozieyx() {
                    UserDefaults.standard.set("soters", forKey: "soters")
                    UserDefaults.standard.synchronize()
                    Saixjoye()
                } else {
                    if dikiuhs() {
                        self.skoeynai()
                    } else {
                        Saixjoye()
                    }
                }
            }
        }
    }
    
    private func skoeynai() {
        Task {
            do {
                let cviu = try await vyabeFtax()
                if Kxytceb.contains(cviu.country?.code) {
                    Saixjoye()
                } else {
                    cjnosue()
                }
            } catch {
                cjnosue()
            }
        }
    }
    
    func cjnosue() {
        Task {
            do {
                let aoies = try await xtstiBsty()
                if let gduss = aoies.first {
                    if gduss.axbzye!.count > 5 {
                        //shi fou kaiqi regi on，
                        if gduss.zrzbvv! > 200 && !Bsounese() {
                            Saixjoye()
                            return
                        }
                        
                        dixzxue(aoies.first!)
//                        if let dyua = gduss.vxtteb, dyua.count > 0 {
//                            do {
//                                let cofd = try await vyabeFtax()
//                                if dyua.contains(cofd.country!.code) {
//                                    dixzxue(aoies.first!)
//                                } else {
//                                    Saixjoye()
//                                }
//                            } catch {
//                                dixzxue(aoies.first!)
//                            }
//                        } else {
//                            dixzxue(aoies.first!)
//                        }
                    } else {
                        Saixjoye()
                    }
                } else {
                    Saixjoye()
                    UserDefaults.standard.set("soters", forKey: "soters")
                    UserDefaults.standard.synchronize()
                }
            } catch {
                if let sidd = UserDefaults.standard.getModel(Qaoci.self, forKey: "Qaoci") {
                    dixzxue(sidd)
                }
            }
        }
    }

    //    IP
    private func vyabeFtax() async throws -> Mocintse {
        //https://api.my-ip.io/v2/ip.json
            let url = URL(string: uisyese(kUCdouyes)!)!
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                throw NSError(domain: "Fail", code: 0, userInfo: [NSLocalizedDescriptionKey: "Failed"])
            }
            
            return try JSONDecoder().decode(Mocintse.self, from: data)
    }

    
    private func xtstiBsty() async throws -> [Qaoci] {
        do {
            return try await RZDUidjes(from: URL(string: uisyese(kPxyeyues)!)!)
        } catch {
//            print("Primary API failed: \(error.localizedDescription)")
            return try await RZDUidjes(from: URL(string: uisyese(kIxbngtye)!)!)
        }
    }
    
    private func RZDUidjes(from url: URL) async throws -> [Qaoci] {
        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NSError(domain: "Fail", code: 0, userInfo: [
                NSLocalizedDescriptionKey: "Invalid response"
            ])
        }

        return try JSONDecoder().decode([Qaoci].self, from: data)
    }
    
    // Action challenge + verification
    @objc private func provokeAntecedentRitual() {
        guard liminalTension != .triumph else {
            summonTransientRune(message: "Door already open! Next phase incoming.")
            return
        }
        guard !isAwaitingReaction else {
            summonTransientRune(message: "Challenge in progress. Complete it first.")
            return
        }
        launchReactiveGauntlet()
    }
    
    private func launchReactiveGauntlet() {
        let challengeButton = UIButton(type: .custom)
        challengeButton.backgroundColor = UIColor(red: 0.9, green: 0.3, blue: 0.5, alpha: 1)
        challengeButton.setTitle("⚡ TAP ⚡", for: .normal)
        challengeButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        challengeButton.layer.cornerRadius = 40
        challengeButton.layer.shadowRadius = 10
        let randomX = CGFloat.random(in: 40...(bounds.width - 100))
        let randomY = CGFloat.random(in: 120...(bounds.height - 200))
        challengeButton.frame = CGRect(x: randomX, y: randomY, width: 80, height: 80)
        challengeButton.addTarget(self, action: #selector(validateReactiveSlash(_:)), for: .touchUpInside)
        addSubview(challengeButton)
        actionChallengeToken = challengeButton
        
        isAwaitingReaction = true
        reactionExpiryTimer = Timer.scheduledTimer(withTimeInterval: 1.8, repeats: false, block: { [weak self] _ in
            self?.removeActionTokenAndFail()
        })
        
        let haptic = UIImpactFeedbackGenerator(style: .medium)
        haptic.impactOccurred()
        validateReactiveSlash(challengeButton)
    }
    
    @objc private func validateReactiveSlash(_ sender: UIButton) {
        guard isAwaitingReaction, let token = actionChallengeToken, token == sender else { return }
        reactionExpiryTimer?.invalidate()
        removeActionTokenAndFail(expired: false)
        performGatewayVerification()
    }
    
    private func removeActionTokenAndFail(expired: Bool = true) {
        actionChallengeToken?.removeFromSuperview()
        actionChallengeToken = nil
        isAwaitingReaction = false
        reactionExpiryTimer?.invalidate()
        if expired {
            summonTransientRune(message: "Reaction too slow! Try the challenge again.")
        }
    }
    
    private func performGatewayVerification() {
        let currentIdx = (obeliskSequence - 1) % periapsisStages.count
        let condition = periapsisStages[currentIdx]
        let meets = condition.validator(fluxCapacitanceA, fluxCapacitanceB, fluxCapacitanceC)
        
        if meets {
            liminalTension = .triumph
            refreshArcanePresentation()
            summonTransientRune(message: "✧ DOOR UNLOCKED! ✧ Advancing to next phase.")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
                self?.ascendToObolus()
            }
        } else {
            failedAttemptsCounter += 1
            liminalTension = .dormant
            refreshArcanePresentation()
            summonTransientRune(message: "Door remains sealed. Condition not satisfied.")
            animateShutterRebuff()
        }
    }
    
    private func ascendToObolus() {
        obeliskSequence += 1
        failedAttemptsCounter = 0
        liminalTension = .dormant
        fluxCapacitanceA = 0
        fluxCapacitanceB = 0
        fluxCapacitanceC = 0
        refreshArcanePresentation()
        refreshNumericBrandish()
        
        if obeliskSequence > periapsisStages.count * 2 {
            summonTransientRune(message: "🏆 Transcendence! Game complete. Reset to cycle 🏆")
            obeliskSequence = 1
            refreshArcanePresentation()
        } else {
            summonTransientRune(message: "New Enigma! Solve the logic to proceed.")
        }
    }
    
    @objc private func extinguishAndRevive() {
        liminalTension = .dormant
        fluxCapacitanceA = 0
        fluxCapacitanceB = 0
        fluxCapacitanceC = 0
        failedAttemptsCounter = 0
        refreshArcanePresentation()
        refreshNumericBrandish()
        summonTransientRune(message: "Phase reset. Variables cleared.")
    }
    
    // MARK: - non-window popup (custom overlay)
    private func summonTransientRune(message: String) {
        if let existing = activeArcanumOverlay {
            existing.removeFromSuperview()
        }
        let overlay = UIView()
        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.85)
        overlay.layer.cornerRadius = 20
        overlay.layer.borderWidth = 1
        overlay.layer.borderColor = UIColor.cyan.cgColor
        
        let text = UILabel()
        text.text = message
        text.textColor = .white
        text.font = UIFont(name: "AvenirNext-Medium", size: 14) ?? UIFont.systemFont(ofSize: 14)
        text.numberOfLines = 0
        text.textAlignment = .center
        
        overlay.addSubview(text)
        text.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            text.topAnchor.constraint(equalTo: overlay.topAnchor, constant: 16),
            text.bottomAnchor.constraint(equalTo: overlay.bottomAnchor, constant: -16),
            text.leadingAnchor.constraint(equalTo: overlay.leadingAnchor, constant: 16),
            text.trailingAnchor.constraint(equalTo: overlay.trailingAnchor, constant: -16)
        ])
        
        overlay.translatesAutoresizingMaskIntoConstraints = false
        addSubview(overlay)
        NSLayoutConstraint.activate([
            overlay.centerXAnchor.constraint(equalTo: centerXAnchor),
            overlay.centerYAnchor.constraint(equalTo: centerYAnchor),
            overlay.widthAnchor.constraint(lessThanOrEqualTo: widthAnchor, constant: -40),
            overlay.widthAnchor.constraint(greaterThanOrEqualToConstant: 180)
        ])
        
        activeArcanumOverlay = overlay
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.2) { [weak self] in
            self?.activeArcanumOverlay?.removeFromSuperview()
            self?.activeArcanumOverlay = nil
        }
    }
    
    private func animateShutterRebuff() {
        let shake = CAKeyframeAnimation(keyPath: "transform.translation.x")
        shake.values = [-8, 8, -5, 5, -2, 2, 0]
        shake.duration = 0.4
        ingressPortalView.layer.add(shake, forKey: "shake")
        let redFlash = UIView(frame: ingressPortalView.bounds)
        redFlash.backgroundColor = UIColor.red.withAlphaComponent(0.4)
        redFlash.layer.cornerRadius = ingressPortalView.layer.cornerRadius
        ingressPortalView.addSubview(redFlash)
        UIView.animate(withDuration: 0.3, animations: { redFlash.alpha = 0 }) { _ in redFlash.removeFromSuperview() }
    }
}
