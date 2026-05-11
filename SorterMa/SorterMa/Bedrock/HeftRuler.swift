//
//  HeftRuler.swift
//  SorterMa
//

import UIKit

enum HeftRuler {

    static var windowBounds: CGRect {
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let win = scene.windows.first {
            return win.bounds
        }
        return UIScreen.main.bounds
    }

    static var shortEdge: CGFloat { min(windowBounds.width, windowBounds.height) }
    static var longEdge:  CGFloat { max(windowBounds.width, windowBounds.height) }

    static var isPad: Bool {
        UIDevice.current.userInterfaceIdiom == .pad
    }

    static var isCompactPhone: Bool {
        !isPad && shortEdge <= 375
    }

    static func scaled(_ v: CGFloat) -> CGFloat {
        let base: CGFloat = 390
        let factor = shortEdge / base
        return (v * min(factor, 1.35)).rounded()
    }

    static func corner(_ v: CGFloat) -> CGFloat {
        scaled(v)
    }

    static func pad(_ v: CGFloat) -> CGFloat {
        scaled(v)
    }

    static func safeInsets(of view: UIView?) -> UIEdgeInsets {
        view?.safeAreaInsets ?? .zero
    }

    static func clampedStage(width total: CGFloat) -> CGFloat {
        isPad ? min(total, 560) : total
    }
}
