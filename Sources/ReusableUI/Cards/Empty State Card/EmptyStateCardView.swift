//
//  EmptyStateCardView.swift
//
//
//  Created by Navneet Verma on 1/28/20.
//

import SwiftUI

/// A placeholder card with a title, optional subtitle, and optional leading and trailing icons.
public struct EmptyStateCardView: View {

    public enum CardStyle: Sendable {
        /// Blue background, white content.
        case primary
        /// White background, blue content.
        case secondary

        var textColor: Color {
            self == .primary ? Color.SS.Grey.white : Color.SS.accent
        }

        var backgroundColor: Color {
            self == .primary ? Color.SS.accent : Color.SS.Grey.white
        }
    }

    let title: String
    let subtitle: String?
    let leadingImage: Image?
    let trailingImage: Image?
    let cardStyle: CardStyle

    public init(title: String, subtitle: String? = nil, leadingImage: Image? = nil, trailingImage: Image? = nil, cardStyle: CardStyle = .primary) {
        self.title = title
        self.subtitle = subtitle
        self.leadingImage = leadingImage
        self.trailingImage = trailingImage
        self.cardStyle = cardStyle
    }

    public var body: some View {
        HStack(spacing: 0) {
            leadingImage?
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
                .frame(width: 55)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.headline)
                if let subtitle {
                    Text(subtitle)
                        .font(.callout)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.leading, leadingImage == nil ? 20 : 0)
            .padding(.vertical, 25)
            trailingImage?
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 15)
                .padding(.horizontal, 15)
                .accessibilityHidden(true)
        }
        .foregroundStyle(cardStyle.textColor)
        .frame(minHeight: 90)
        .dashboardCard(background: cardStyle.backgroundColor)
        .accessibilityElement(children: .combine)
    }

}

#Preview {
    VStack(spacing: 16) {
        EmptyStateCardView(title: "No photos yet", subtitle: "Photos you add will appear here.", leadingImage: Image(systemName: "photo.on.rectangle"), trailingImage: Image(systemName: "chevron.right"))
        EmptyStateCardView(title: "No events today", leadingImage: Image(systemName: "calendar"), cardStyle: .secondary)
    }
    .padding()
}
