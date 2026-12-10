//
//  Chip.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// A small, non-interactive capsule tag.
public struct Chip: View {

    public enum Style: Sendable {
        case `default`
        case alert
        case upsell
        case gray
        case yellow
    }

    let title: String?
    let disabledTitle: String?
    let image: Image?
    let style: Style
    let titleStyle: TextStyle

    @Environment(\.isEnabled) private var isEnabled

    public init(_ title: String? = nil,
                disabledTitle: String? = nil,
                image: Image? = nil,
                style: Style = .default,
                titleStyle: TextStyle = .label3) {
        self.title = title
        self.disabledTitle = disabledTitle
        self.image = image
        self.style = style
        self.titleStyle = titleStyle
    }

    public var body: some View {
        IconTextLabel(title: (!isEnabled ? disabledTitle : nil) ?? title, image: image, iconSize: .small, style: titleStyle)
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .frame(minWidth: 44, minHeight: 22)
            .background(Capsule().fill(backgroundColor))
            .accessibilityElement(children: .combine)
    }

    private var backgroundColor: Color {
        switch style {
        case .default: Color.SS.accent
        case .alert: Color.SS.Red.base
        case .upsell: Color.SS.upsell
        case .gray: Color.SS.Grey.basic
        case .yellow: Color.SS.Yellow.base
        }
    }

    private var foregroundColor: Color {
        guard isEnabled else { return Color.SS.Grey.light }
        // Dark text on light fills (gray, yellow) keeps contrast readable.
        return style == .gray || style == .yellow ? Color.SS.Grey.dark : Color.SS.Grey.white
    }

}

#Preview {
    HStack {
        Chip("Default")
        Chip("Alert", style: .alert)
        Chip("Upsell", style: .upsell)
        Chip("Gray", style: .gray)
        Chip("Yellow", style: .yellow)
    }
    .padding()
}
