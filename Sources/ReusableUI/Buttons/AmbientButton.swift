//
//  AmbientButton.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// Text-only button with no background. The default and white styles are underlined; `dismiss` is muted grey.
public struct AmbientButtonStyle: ButtonStyle {

    public enum Style: Sendable {
        case `default`
        case dismiss
        case white
    }

    let style: Style

    public init(style: Style = .default) {
        self.style = style
    }

    public func makeBody(configuration: Configuration) -> some View {
        AmbientButtonStyleBody(configuration: configuration, style: style)
    }

}

private struct AmbientButtonStyleBody: View {

    let configuration: ButtonStyleConfiguration
    let style: AmbientButtonStyle.Style

    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        configuration.label
            .font(TextStyle.button1.font)
            .underline(style != .dismiss, color: foregroundColor)
            .foregroundStyle(foregroundColor)
            .frame(minHeight: 44)
            .contentShape(Rectangle())
    }

    private var foregroundColor: Color {
        guard isEnabled else { return Color.SS.Grey.light }
        let colors: (base: Color, highlighted: Color) = switch style {
        case .default: (Color.SS.Grey.dark, Color.SS.Grey.medium)
        case .dismiss: (Color.SS.Grey.medium, Color.SS.Grey.dark)
        case .white: (Color.SS.Grey.white, Color.SS.Grey.basic)
        }
        return configuration.isPressed ? colors.highlighted : colors.base
    }

}

public extension ButtonStyle where Self == AmbientButtonStyle {

    static func ambient(_ style: AmbientButtonStyle.Style = .default) -> AmbientButtonStyle {
        AmbientButtonStyle(style: style)
    }

    static var ambient: AmbientButtonStyle { AmbientButtonStyle() }

}

/// An ambient (text-only) button.
public struct AmbientButton: View {

    let title: String
    let disabledTitle: String?
    let style: AmbientButtonStyle.Style
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    public init(_ title: String, disabledTitle: String? = nil, style: AmbientButtonStyle.Style = .default, action: @escaping () -> Void) {
        self.title = title
        self.disabledTitle = disabledTitle
        self.style = style
        self.action = action
    }

    public var body: some View {
        Button((!isEnabled ? disabledTitle : nil) ?? title, action: action)
            .buttonStyle(.ambient(style))
    }

}

#Preview {
    VStack(spacing: 12) {
        AmbientButton("Default") {}
        AmbientButton("Dismiss", style: .dismiss) {}
        AmbientButton("Disabled") {}.disabled(true)
        AmbientButton("White", style: .white) {}
            .padding(.horizontal)
            .background(Color.SS.accent)
    }
    .padding()
}
