//
//  Color+SS.swift
//
//
//  Created by Navneet Verma on 1/22/20.
//

import SwiftUI

public extension Color {

    /// Design-system color palette ("Coral" theme).
    ///
    /// A warm, travel-app style palette: a coral-red brand accent on clean white surfaces with
    /// near-black text and neutral greys.
    ///
    /// Components use the semantic tokens (`accent`, `accentPressed`, `upsell`, …) so the whole
    /// library shares one accent color, defined here.
    enum SS {

        // MARK: Theme

        /// The single brand accent used by every interactive control.
        public static let accent = Color(hex: 0xFF385C)
        /// The accent while pressed.
        public static let accentPressed = Color(hex: 0xE31C5F)
        /// A lighter accent for secondary emphasis.
        public static let accentLight = Color(hex: 0xFF8FA3)
        /// A pale accent tint for backgrounds behind accent-colored content.
        public static let accentSoft = Color(hex: 0xFFF0F3)
        /// Content (text and icons) drawn on top of `accent`.
        public static let onAccent = Grey.white

        /// The signature brand gradient used to fill primary call-to-action buttons.
        public static var accentGradient: LinearGradient {
            LinearGradient(colors: [Color(hex: 0xE61E4D), Color(hex: 0xE31C5F), Color(hex: 0xD70466)],
                           startPoint: .leading,
                           endPoint: .trailing)
        }

        /// `accentGradient` while pressed.
        public static var accentGradientPressed: LinearGradient {
            LinearGradient(colors: [Color(hex: 0xC8174A), Color(hex: 0xC2185B), Color(hex: 0xB0035A)],
                           startPoint: .leading,
                           endPoint: .trailing)
        }

        /// Premium/promotional emphasis that pairs with the accent.
        public static let upsell = Color(hex: 0x6E2BD9)
        public static let upsellPressed = Color(hex: 0x5A1FB8)

        public static let success = Color(hex: 0x008A05)

        // MARK: Palette

        public enum Grey {
            public static let white = Color(hex: 0xFFFFFF)
            /// App background.
            public static let cool = Color(hex: 0xF7F7F7)
            public static let smoke = Color(hex: 0xF2F2F2)
            /// Disabled fills and control tracks.
            public static let basic = Color(hex: 0xEBEBEB)
            /// Borders, placeholders and disabled text.
            public static let light = Color(hex: 0xB0B0B0)
            /// Secondary text.
            public static let medium = Color(hex: 0x717171)
            /// Primary text.
            public static let dark = Color(hex: 0x222222)
            public static let alt1 = Color(hex: 0xFAFAFA)
            public static let alt2 = Color(hex: 0xEBEBEB)
            public static let lockWall = Color(hex: 0xF0F0F0)
        }

        public enum Red {
            public static let base = Color(hex: 0xC13515)
            public static let light = Color(hex: 0xE07A5F)
            public static let dark = Color(hex: 0x9E2A10)
        }

        public enum Yellow {
            public static let base = Color(hex: 0xFFB400)
        }

        /// Kept for source compatibility; these now resolve to the theme accent.
        public enum Blue {
            public static let base = SS.accent
            public static let light = SS.accentLight
            public static let dark = SS.accentPressed
            public static let grey = SS.accent
        }

        /// Kept for source compatibility; these now resolve to the theme accent.
        public enum Slate {
            public static let base = SS.accent
            public static let dark = SS.accentPressed
            public static let midnight = Grey.dark
        }

        public static let videoBackground = Color(hex: 0x222222)

        // MARK: Semantic aliases

        public static let defaultText = Grey.dark
        public static let appTint = accent
        public static let viewBackground = Grey.cool
        public static let listBackground = Grey.cool
        public static let listHeader = Grey.medium
        public static let error = Red.base
    }

    /// Creates a color from a 24-bit RGB integer, e.g. `0x008CC1`.
    init(hex: UInt32, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }

    /// Creates a color from a 6-character hex string such as `"#008CC1"` or `"008CC1"`.
    /// Returns `nil` for malformed input instead of crashing.
    init?(hex string: String) {
        let trimmed = string.trimmingCharacters(in: .whitespacesAndNewlines)
        let digits = trimmed.hasPrefix("#") ? String(trimmed.dropFirst()) : trimmed
        guard digits.count == 6, let value = UInt32(digits, radix: 16) else { return nil }
        self.init(hex: value)
    }

    /// Returns a color with each RGB channel reduced by `amount` (0...1).
    func darker(by amount: Double = 0.2) -> Color {
        adjusted(by: -amount)
    }

    /// Returns a color with each RGB channel increased by `amount` (0...1).
    func lighter(by amount: Double = 0.2) -> Color {
        adjusted(by: amount)
    }

    private func adjusted(by amount: Double) -> Color {
        let resolved = resolve(in: EnvironmentValues())
        func clamp(_ value: Float) -> Double { min(max(Double(value) + amount, 0), 1) }
        return Color(.sRGB, red: clamp(resolved.red), green: clamp(resolved.green), blue: clamp(resolved.blue), opacity: Double(resolved.opacity))
    }

}
