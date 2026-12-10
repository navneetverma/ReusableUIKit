//
//  BubbleCollectionViewCell.swift
//
//
//  Created by Navneet Verma on 3/2/21.
//

import SwiftUI

/// An icon in a ring, with an optional badge, above a centered title.
public struct BubbleView: View {

    let title: String
    let image: Image?
    let badgeText: String?
    let isDottedLine: Bool

    public init(title: String, image: Image?, badgeText: String? = nil, isDottedLine: Bool = false) {
        self.title = title
        self.image = image
        self.badgeText = badgeText
        self.isDottedLine = isDottedLine
    }

    public var body: some View {
        VStack(spacing: 4) {
            RingImageView(image: image, badgeText: badgeText, isDottedLine: isDottedLine)
            Text(title)
                .textStyle(TextStyle.title2.colored(Color.SS.accent))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: 94)
        .accessibilityElement(children: .combine)
    }

}

#Preview {
    DeclarativeGrid(sections: [
        GridSection(cells: [
            GridCell(id: "photos") { BubbleView(title: "Photos", image: Image(systemName: "photo"), badgeText: "12") },
            GridCell(id: "music") { BubbleView(title: "Music", image: Image(systemName: "music.note")) },
            GridCell(id: "add", onSelect: {}) { BubbleView(title: "Add", image: Image(systemName: "plus"), isDottedLine: true) }
        ]) {
            Text("Library").textStyle(.headline2)
        }
    ], layout: GridLayout(columnCount: 3, cellHeight: 130, spacing: 16))
    .padding(.horizontal)
}
