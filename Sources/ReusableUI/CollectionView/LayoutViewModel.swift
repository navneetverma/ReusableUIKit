//
//  LayoutViewModel.swift
//
//
//  Created by Navneet Verma on 3/2/21.
//

import SwiftUI

/// Column layout for a `DeclarativeGrid`.
public struct GridLayout: Sendable {

    public var columnCount: Int
    /// Fixed cell height, or `nil` for square cells.
    public var cellHeight: CGFloat?
    /// Spacing between rows and columns, and above and below each section.
    public var spacing: CGFloat

    public init(columnCount: Int, cellHeight: CGFloat? = nil, spacing: CGFloat = 8) {
        self.columnCount = max(1, columnCount)
        self.cellHeight = cellHeight
        self.spacing = spacing
    }

    /// Top-aligned flexible columns.
    var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: spacing, alignment: .top), count: columnCount)
    }

}
