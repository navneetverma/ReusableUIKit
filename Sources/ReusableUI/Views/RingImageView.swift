//
//  RingImageView.swift
//
//
//  Created by Navneet Verma on 3/2/21.
//

import SwiftUI

/// An image centered in a circular outline, with an optional count badge in the top-trailing corner.
public struct RingImageView: View {

    let image: Image?
    let badgeText: String?
    let isDottedLine: Bool

    public init(image: Image?, badgeText: String? = nil, isDottedLine: Bool = false) {
        self.image = image
        self.badgeText = badgeText
        self.isDottedLine = isDottedLine
    }

    public var body: some View {
        ZStack {
            Circle()
                .strokeBorder(Color.SS.accent, style: StrokeStyle(lineWidth: 1, dash: isDottedLine ? [3, 3] : []))
            image
        }
        .aspectRatio(1, contentMode: .fit)
        .overlay(alignment: .topTrailing) {
            if let badgeText, !badgeText.isEmpty {
                Text(badgeText)
                    .textStyle(TextStyle.title3.colored(Color.SS.Grey.cool))
                    .frame(minWidth: 24, minHeight: 24)
                    .background(Capsule().fill(Color.SS.accent))
            }
        }
    }

}

#Preview {
    HStack(spacing: 24) {
        RingImageView(image: Image(systemName: "bell"), badgeText: "3")
            .frame(width: 80)
        RingImageView(image: Image(systemName: "plus"), isDottedLine: true)
            .frame(width: 80)
    }
    .padding()
}
