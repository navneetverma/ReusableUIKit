//
//  IconTextButton.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// Icon size used by buttons that show an image next to their title.
public enum IconSize: CGFloat, Sendable {
    case `default` = 24
    case small = 16
}

/// An optional icon followed by a title, the shared label layout for the design-system buttons.
struct IconTextLabel: View {

    let title: String?
    let image: Image?
    var iconSize: IconSize = .default
    let style: TextStyle

    var body: some View {
        HStack(spacing: 8) {
            if let image {
                image
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: iconSize.rawValue, maxHeight: iconSize.rawValue)
            }
            if let title, !title.isEmpty {
                Text(title)
                    .font(style.font)
                    .textCase(style.textCase)
                    .lineLimit(1)
            }
        }
    }

}
