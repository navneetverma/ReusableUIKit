//
//  LinkButton.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// An underlined link, optionally preceded by a plain label (inline or stacked) and an icon.
public struct LinkButton: View {

    public enum Style: Sendable {
        case `default`
        case white
    }

    public enum Size: Sendable {
        case `default`
        case small
    }

    public enum LabelPosition: Sendable {
        case inline
        case stacked
    }

    public struct Label: Sendable {
        public var text: String
        public var position: LabelPosition

        public init(_ text: String, position: LabelPosition = .inline) {
            self.text = text
            self.position = position
        }
    }

    let link: String
    let label: Label?
    let image: Image?
    let style: Style
    let size: Size
    let action: () -> Void

    public init(_ link: String,
                label: Label? = nil,
                image: Image? = nil,
                style: Style = .default,
                size: Size = .default,
                action: @escaping () -> Void) {
        self.link = link
        self.label = label
        self.image = image
        self.style = style
        self.size = size
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let image {
                    image
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: iconSize.rawValue, maxHeight: iconSize.rawValue)
                }
                Text(link)
            }
        }
        .buttonStyle(LinkButtonStyle(style: style, size: size, label: label))
    }

    private var iconSize: IconSize {
        size == .small ? .small : .default
    }

}

/// Styles the button label as an underlined link and draws the optional leading label.
struct LinkButtonStyle: ButtonStyle {

    let style: LinkButton.Style
    let size: LinkButton.Size
    let label: LinkButton.Label?

    func makeBody(configuration: Configuration) -> some View {
        LinkButtonStyleBody(configuration: configuration, style: style, size: size, label: label)
    }

}

private struct LinkButtonStyleBody: View {

    let configuration: ButtonStyleConfiguration
    let style: LinkButton.Style
    let size: LinkButton.Size
    let label: LinkButton.Label?

    @Environment(\.isEnabled) private var isEnabled

    var body: some View {
        let layout = label?.position == .stacked
            ? AnyLayout(VStackLayout(spacing: 0))
            : AnyLayout(HStackLayout(alignment: .firstTextBaseline, spacing: 4))
        layout {
            if let label {
                Text(label.text)
                    .font(TextStyle.body2.font)
                    .foregroundStyle(labelColor)
            }
            configuration.label
                .font(linkStyle.font)
                .underline(color: linkColor)
                .foregroundStyle(linkColor)
        }
        .multilineTextAlignment(.center)
        .lineLimit(label?.position == .stacked ? nil : 1)
        .frame(minHeight: 44)
        .contentShape(Rectangle())
    }

    private var linkStyle: TextStyle {
        size == .small ? .link2 : .link1
    }

    private var linkColor: Color {
        guard isEnabled else { return Color.SS.Grey.light }
        switch style {
        case .default:
            return configuration.isPressed ? Color.SS.Grey.medium : Color.SS.Grey.dark
        case .white:
            return configuration.isPressed ? Color.SS.Grey.basic : Color.SS.Grey.white
        }
    }

    private var labelColor: Color {
        guard isEnabled else { return Color.SS.Grey.light }
        return style == .white ? Color.SS.Grey.white : Color.SS.Grey.medium
    }

}

#Preview {
    VStack(spacing: 12) {
        LinkButton("Learn more") {}
        LinkButton("Sign in", label: .init("Already have an account?")) {}
        LinkButton("Contact support", label: .init("Need help?", position: .stacked), size: .small) {}
        LinkButton("Open settings", image: Image(systemName: "gear")) {}
        LinkButton("Disabled") {}.disabled(true)
    }
    .padding()
}
