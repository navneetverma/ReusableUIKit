//
//  Font+SS.swift
//
//
//  Created by Navneet Verma on 1/22/20.
//

import CoreText
import SwiftUI

public extension Font {

    /// Design-system typeface (DIN Next LT Pro).
    enum SS {
        public enum Weight: CaseIterable, Sendable {
            case ultraLight
            case light
            case regular
            case medium

            /// PostScript name of the bundled font file.
            public var fontName: String {
                FontRegistration.ensureRegistered()
                switch self {
                case .ultraLight: return "DINNextLTPro-UltraLight"
                case .light: return "DINNextLTPro-Light"
                case .regular: return "DINNextLTPro-Regular"
                case .medium: return "DINNextLTPro-Medium"
                }
            }
        }

        /// Returns the design-system font. The size scales with Dynamic Type relative to `textStyle`.
        public static func font(size: CGFloat, weight: Weight = .regular, relativeTo textStyle: Font.TextStyle = .body) -> Font {
            .custom(weight.fontName, size: size, relativeTo: textStyle)
        }

        /// Returns the design-system font at a fixed size that ignores Dynamic Type.
        public static func fixedFont(size: CGFloat, weight: Weight = .regular) -> Font {
            .custom(weight.fontName, fixedSize: size)
        }
    }

}

/// Registers the fonts bundled with the package so they can be used by name.
///
/// Fonts register themselves the first time they're used, but calling this at app launch
/// guarantees they're available to any code that references them by name.
public func registerReusableUIFonts() {
    FontRegistration.ensureRegistered()
}

enum FontRegistration {

    static let fontNames = ["DINNextLTPro-UltraLight", "DINNextLTPro-Light", "DINNextLTPro-Regular", "DINNextLTPro-Medium"]

    /// Registration runs exactly once, the first time this is accessed.
    private static let registered: Bool = {
        for name in fontNames {
            guard let url = Bundle.module.url(forResource: name, withExtension: "otf") else { continue }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
        return true
    }()

    static func ensureRegistered() {
        _ = registered
    }

}
