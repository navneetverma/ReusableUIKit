//
//  CollectionViewDataSource.swift
//
//
//  Created by Navneet Verma on 3/2/21.
//

import SwiftUI

/// A scrolling grid of `GridSection`s with top-aligned, equal-width columns.
public struct DeclarativeGrid: View {

    let sections: [GridSection]
    let layout: GridLayout

    public init(sections: [GridSection], layout: GridLayout) {
        self.sections = sections
        self.layout = layout
    }

    public var body: some View {
        ScrollView {
            LazyVGrid(columns: layout.columns, spacing: layout.spacing) {
                ForEach(sections) { section in
                    Section {
                        ForEach(section.cells) { cell in
                            cellView(cell)
                        }
                    } header: {
                        section.header
                    } footer: {
                        section.footer
                    }
                }
            }
            .padding(.vertical, layout.spacing)
        }
    }

    @ViewBuilder
    private func cellView(_ cell: GridCell) -> some View {
        let content = sized(cell.content)
        if let onSelect = cell.onSelect {
            Button(action: onSelect) { content.contentShape(Rectangle()) }
                .buttonStyle(.plain)
        } else {
            content
        }
    }

    @ViewBuilder
    private func sized(_ content: AnyView) -> some View {
        if let cellHeight = layout.cellHeight {
            content.frame(maxWidth: .infinity, minHeight: cellHeight, maxHeight: cellHeight, alignment: .top)
        } else {
            content.frame(maxWidth: .infinity).aspectRatio(1, contentMode: .fit)
        }
    }

}
