//
//  TextStyle.swift
//
//
//  Created by Navneet Verma on 1/22/20.
//

import SwiftUI
import UIKit

/// Design-system text styles.
public struct TextStyle: Sendable, Equatable {

    public var size: CGFloat
    public var weight: Font.SS.Weight
    public var color: Color
    /// Minimum line height in points, or `nil` to use the font's natural line height.
    public var minimumLineHeight: CGFloat?
    public var textCase: Text.Case?
    public var isUnderlined: Bool
    /// Text style Dynamic Type scales relative to.
    public var relativeTo: Font.TextStyle

    public init(size: CGFloat,
                weight: Font.SS.Weight = .regular,
                color: Color = Color.SS.defaultText,
                minimumLineHeight: CGFloat? = nil,
                textCase: Text.Case? = nil,
                isUnderlined: Bool = false,
                relativeTo: Font.TextStyle = .body) {
        self.size = size
        self.weight = weight
        self.color = color
        self.minimumLineHeight = minimumLineHeight
        self.textCase = textCase
        self.isUnderlined = isUnderlined
        self.relativeTo = relativeTo
    }

    public var font: Font {
        Font.SS.font(size: size, weight: weight, relativeTo: relativeTo)
    }

    /// Extra line spacing needed to reach `minimumLineHeight`.
    var lineSpacing: CGFloat {
        guard let minimumLineHeight,
              let uiFont = UIFont(name: weight.fontName, size: size) else { return 0 }
        return max(0, minimumLineHeight - uiFont.lineHeight)
    }

    // MARK: - Variants

    public func colored(_ color: Color) -> TextStyle {
        var copy = self
        copy.color = color
        return copy
    }

    public func weighted(_ weight: Font.SS.Weight) -> TextStyle {
        var copy = self
        copy.weight = weight
        return copy
    }

    public func cased(_ textCase: Text.Case?) -> TextStyle {
        var copy = self
        copy.textCase = textCase
        return copy
    }

    public func underlined(_ isUnderlined: Bool = true) -> TextStyle {
        var copy = self
        copy.isUnderlined = isUnderlined
        return copy
    }

}

// MARK: - Styles

public extension TextStyle {

    static let headline1 = TextStyle(size: 26, weight: .light, minimumLineHeight: 30, relativeTo: .largeTitle)
    static let headline2 = TextStyle(size: 20, weight: .regular, minimumLineHeight: 25, relativeTo: .title)
    static let title1 = TextStyle(size: 20, weight: .light, relativeTo: .title2)
    static let title2 = TextStyle(size: 16, weight: .regular, minimumLineHeight: 20, relativeTo: .headline)
    static let title3 = TextStyle(size: 14, weight: .medium, minimumLineHeight: 18, relativeTo: .subheadline)
    static let title4 = TextStyle(size: 12, weight: .regular, textCase: .uppercase, relativeTo: .caption)
    static let body1 = TextStyle(size: 16, weight: .light, minimumLineHeight: 20, relativeTo: .body)
    static let body2 = TextStyle(size: 16, weight: .regular, relativeTo: .body)
    static let body3 = TextStyle(size: 14, weight: .regular, relativeTo: .callout)
    static let body4 = TextStyle(size: 14, weight: .light, minimumLineHeight: 18, relativeTo: .callout)
    static let label1 = TextStyle(size: 14, weight: .regular, relativeTo: .subheadline)
    static let label2 = TextStyle(size: 14, weight: .regular, minimumLineHeight: 18, textCase: .uppercase, relativeTo: .subheadline)
    static let label3 = TextStyle(size: 12, weight: .medium, relativeTo: .caption)
    static let label4 = TextStyle(size: 10, weight: .regular, relativeTo: .caption2)
    static let message1 = TextStyle(size: 12, weight: .light, minimumLineHeight: 16, relativeTo: .footnote)
    static let message2 = TextStyle(size: 12, weight: .regular, relativeTo: .footnote)
    static let button1 = TextStyle(size: 16, weight: .medium, relativeTo: .headline)
    // Links are dark and underlined: coral text on white is too low-contrast for body-size text.
    static let link1 = TextStyle(size: 16, weight: .medium, color: Color.SS.defaultText, isUnderlined: true, relativeTo: .body)
    static let link2 = TextStyle(size: 14, weight: .medium, color: Color.SS.defaultText, isUnderlined: true, relativeTo: .callout)

}

// MARK: - View modifier

struct TextStyleModifier: ViewModifier {

    let style: TextStyle

    func body(content: Content) -> some View {
        content
            .font(style.font)
            .foregroundStyle(style.color)
            .lineSpacing(style.lineSpacing)
            .textCase(style.textCase)
            .underline(style.isUnderlined)
    }

}

public extension View {

    /// Applies a design-system text style (font, color, line height, case and underline).
    func textStyle(_ style: TextStyle) -> some View {
        modifier(TextStyleModifier(style: style))
    }

}

#Preview {
    ScrollView {
        VStack(alignment: .leading, spacing: 8) {
            Text("Headline 1").textStyle(.headline1)
            Text("Headline 2").textStyle(.headline2)
            Text("Title 1").textStyle(.title1)
            Text("Title 2").textStyle(.title2)
            Text("Title 3").textStyle(.title3)
            Text("Title 4").textStyle(.title4)
            Text("Body 1").textStyle(.body1)
            Text("Body 2").textStyle(.body2)
            Text("Body 3").textStyle(.body3)
            Text("Body 4").textStyle(.body4)
            Text("Label 1").textStyle(.label1)
            Text("Label 2").textStyle(.label2)
            Text("Message 1").textStyle(.message1)
            Text("Link 1").textStyle(.link1)
        }
        .padding()
    }
}
