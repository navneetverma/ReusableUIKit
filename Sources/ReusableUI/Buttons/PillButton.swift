//
//  PillButton.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// Capsule-shaped button with a capitalized title. The default style is a white pill with a hairline
/// border; `alert` and `upsell` use a soft tint of their color.
public struct PillButtonStyle: ButtonStyle {

    public enum Style: Sendable {
        case `default`
        case alert
        case upsell
    }

    let style: Style

    public init(style: Style = .default) {
        self.style = style
    }

    public func makeBody(configuration: Configuration) -> some View {
        PillButtonStyleBody(configuration: configuration, style: style)
    }

}

private struct PillButtonStyleBody: View {

    let configuration: ButtonStyleConfiguration
    let style: PillButtonStyle.Style

    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        configuration.label
            .font(TextStyle.button1.font)
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 16)
            .frame(minWidth: 44, minHeight: 36)
            .background { background }
            .contentShape(Capsule())
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }

    @ViewBuilder
    private var background: some View {
        if style == .default {
            // White pill with a hairline border that darkens while pressed.
            Capsule()
                .fill(Color.SS.Grey.white)
                .overlay {
                    Capsule().strokeBorder(configuration.isPressed ? Color.SS.Grey.dark : Color.SS.Grey.light, lineWidth: 1)
                }
                .shadow(color: .black.opacity(0.06), radius: 3, y: 1)
        } else {
            Capsule().fill(tintColor.opacity(configuration.isPressed ? 0.2 : 0.1))
        }
    }

    /// The style color, used for the label and (faintly) for the background.
    private var tintColor: Color {
        switch style {
        case .default: Color.SS.accent
        case .alert: Color.SS.Red.base
        case .upsell: Color.SS.upsell
        }
    }

    private var foregroundColor: Color {
        guard isEnabled else { return Color.SS.Grey.light }
        let colors: (base: Color, highlighted: Color) = switch style {
        case .default: (Color.SS.Grey.dark, Color.SS.Grey.dark)
        case .alert: (Color.SS.Red.base, Color.SS.Red.dark)
        case .upsell: (Color.SS.upsell, Color.SS.upsellPressed)
        }
        return configuration.isPressed ? colors.highlighted : colors.base
    }

}

public extension ButtonStyle where Self == PillButtonStyle {

    static func pill(_ style: PillButtonStyle.Style = .default) -> PillButtonStyle {
        PillButtonStyle(style: style)
    }

    static var pill: PillButtonStyle { PillButtonStyle() }

}

/// A pill button with an optional icon.
public struct PillButton: View {

    let title: String?
    let disabledTitle: String?
    let image: Image?
    let style: PillButtonStyle.Style
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    public init(_ title: String? = nil,
                disabledTitle: String? = nil,
                image: Image? = nil,
                style: PillButtonStyle.Style = .default,
                action: @escaping () -> Void) {
        self.title = title
        self.disabledTitle = disabledTitle
        self.image = image
        self.style = style
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            IconTextLabel(title: ((!isEnabled ? disabledTitle : nil) ?? title)?.localizedCapitalized, image: image, style: .button1)
        }
        .buttonStyle(.pill(style))
    }

}

#Preview {
    VStack(spacing: 12) {
        PillButton("default pill") {}
        PillButton("alert", image: Image(systemName: "bell.fill"), style: .alert) {}
        PillButton("upsell", style: .upsell) {}
        PillButton("disabled") {}.disabled(true)
    }
    .padding()
}
