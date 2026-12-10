//
//  CTAButton.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// Call-to-action button style.
///
/// - `primary`: filled background, uppercase title.
/// - `secondary`: 2pt outline, uppercase title.
/// - `tertiary`: text only, capitalized title.
public struct CTAButtonStyle: ButtonStyle {

    public enum Priority: Sendable {
        case primary
        case secondary
        case tertiary
    }

    public enum Style: Sendable {
        case `default`
        case alert
        case upsell
        case white
    }

    let priority: Priority
    let style: Style

    public init(priority: Priority = .primary, style: Style = .default) {
        self.priority = priority
        self.style = style
    }

    public func makeBody(configuration: Configuration) -> some View {
        CTAButtonStyleBody(configuration: configuration, priority: priority, style: style)
    }

}

private struct CTAButtonStyleBody: View {

    let configuration: ButtonStyleConfiguration
    let priority: CTAButtonStyle.Priority
    let style: CTAButtonStyle.Style

    @Environment(\.isEnabled) private var isEnabled

    private static let cornerRadius: CGFloat = 3

    var body: some View {
        configuration.label
            .font(TextStyle.button1.font)
            .textCase(priority == .tertiary ? nil : .uppercase)
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 24)
            .frame(minWidth: 44, minHeight: priority == .tertiary ? 44 : 56)
            .background { background }
            .contentShape(RoundedRectangle(cornerRadius: Self.cornerRadius))
    }

    @ViewBuilder
    private var background: some View {
        let shape = RoundedRectangle(cornerRadius: Self.cornerRadius)
        switch priority {
        case .primary:
            shape.fill(isEnabled ? accentColor : Color.SS.Grey.basic)
        case .secondary:
            if isEnabled {
                shape.strokeBorder(accentColor, lineWidth: 2)
            } else {
                shape.fill(Color.SS.Grey.basic)
            }
        case .tertiary:
            Color.clear
        }
    }

    /// The style color, or its highlighted variant while pressed.
    private var accentColor: Color {
        let colors: (base: Color, highlighted: Color) = switch style {
        case .default: (Color.SS.accent, Color.SS.accentPressed)
        case .alert: (Color.SS.Red.base, Color.SS.Red.dark)
        case .upsell: (Color.SS.upsell, Color.SS.upsellPressed)
        case .white: (Color.SS.Grey.white, Color.SS.Grey.light)
        }
        return configuration.isPressed ? colors.highlighted : colors.base
    }

    private var foregroundColor: Color {
        guard isEnabled else {
            return priority == .tertiary ? Color.SS.Grey.light : Color.SS.Grey.medium
        }
        switch priority {
        case .primary:
            return style == .white ? Color.SS.Grey.dark : Color.SS.Grey.white
        case .secondary, .tertiary:
            return accentColor
        }
    }

}

public extension ButtonStyle where Self == CTAButtonStyle {

    static func cta(_ priority: CTAButtonStyle.Priority = .primary, style: CTAButtonStyle.Style = .default) -> CTAButtonStyle {
        CTAButtonStyle(priority: priority, style: style)
    }

    static var cta: CTAButtonStyle { CTAButtonStyle() }

}

/// A call-to-action button with an optional icon, disabled title and loading spinner.
public struct CTAButton: View {

    let title: String?
    let disabledTitle: String?
    let image: Image?
    let priority: CTAButtonStyle.Priority
    let style: CTAButtonStyle.Style
    let isLoading: Bool
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    /// - Parameter isLoading: Shows a spinner in place of the title and ignores taps (formerly `SpinnerButton`).
    public init(_ title: String? = nil,
                disabledTitle: String? = nil,
                image: Image? = nil,
                priority: CTAButtonStyle.Priority = .primary,
                style: CTAButtonStyle.Style = .default,
                isLoading: Bool = false,
                action: @escaping () -> Void) {
        self.title = title
        self.disabledTitle = disabledTitle
        self.image = image
        self.priority = priority
        self.style = style
        self.isLoading = isLoading
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            IconTextLabel(title: displayedTitle, image: image, style: .button1)
                .opacity(isLoading ? 0 : 1)
                .overlay {
                    if isLoading {
                        ProgressView()
                            .tint(spinnerTint)
                    }
                }
        }
        .buttonStyle(.cta(priority, style: style))
        .allowsHitTesting(!isLoading)
        .accessibilityValue(isLoading ? Text("Loading") : Text(""))
    }

    private var displayedTitle: String? {
        let text = (!isEnabled ? disabledTitle : nil) ?? title
        return priority == .tertiary ? text?.localizedCapitalized : text
    }

    private var spinnerTint: Color {
        switch priority {
        case .primary:
            return style == .white ? Color.SS.Grey.dark : Color.SS.Grey.white
        case .secondary, .tertiary:
            return Color.SS.accent
        }
    }

}

#Preview {
    ScrollView {
        VStack(spacing: 12) {
            CTAButton("Primary") {}
            CTAButton("Secondary", priority: .secondary) {}
            CTAButton("tertiary action", priority: .tertiary) {}
            CTAButton("Alert", style: .alert) {}
            CTAButton("Upsell", image: Image(systemName: "star.fill"), style: .upsell) {}
            CTAButton("Loading", isLoading: true) {}
            CTAButton("Enabled", disabledTitle: "Disabled") {}.disabled(true)
            CTAButton("Disabled", priority: .secondary) {}.disabled(true)
            CTAButton("White", style: .white) {}
                .padding()
                .background(Color.SS.accent)
        }
        .padding()
    }
}
