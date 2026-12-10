//
//  IconText.swift
//
//
//  Created by Navneet Verma on 1/22/20.
//

import SwiftUI

/// Styled text with an optional leading icon aligned to the first line.
public struct IconText: View {

    let text: String
    let style: TextStyle
    let icon: Image?
    let iconTint: Color?

    public init(_ text: String, style: TextStyle, icon: Image? = nil, iconTint: Color? = nil) {
        self.text = text
        self.style = style
        self.icon = icon
        self.iconTint = iconTint
    }

    public var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 6) {
            if let icon {
                icon
                    .renderingMode(iconTint == nil ? .original : .template)
                    .foregroundStyle(iconTint ?? style.color)
                    .alignmentGuide(.firstTextBaseline) { $0[.bottom] - 4 }
            }
            Text(text)
                .textStyle(style)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

}

public enum ImagePlacement: Sendable {
    case leading
    case trailing
}

public extension Text {

    /// Text with an inline image, e.g. an icon next to a label that wraps with the text.
    init(_ title: String, image: Image, placement: ImagePlacement = .leading) {
        switch placement {
        case .leading:
            self = Text("\(image) \(title)")
        case .trailing:
            self = Text("\(title) \(image)")
        }
    }

}

#Preview {
    VStack(alignment: .leading, spacing: 16) {
        IconText("Your password expires in 3 days.", style: .message1, icon: Image(systemName: "exclamationmark.triangle"), iconTint: Color.SS.Red.base)
        Text("Trailing icon", image: Image(systemName: "chevron.right"), placement: .trailing)
            .textStyle(.body2)
    }
    .padding()
}
