//
//  CollectionSection.swift
//
//
//  Created by Navneet Verma on 3/2/21.
//

import SwiftUI

/// A section of cells in a `DeclarativeGrid`, with an optional header and footer.
public struct GridSection: Identifiable {

    public let id: AnyHashable
    let header: AnyView?
    public var cells: [GridCell]
    let footer: AnyView?

    public init(id: AnyHashable = UUID(), cells: [GridCell]) {
        self.id = id
        self.header = nil
        self.cells = cells
        self.footer = nil
    }

    public init<Header: View, Footer: View>(id: AnyHashable = UUID(),
                                            cells: [GridCell],
                                            @ViewBuilder header: () -> Header,
                                            @ViewBuilder footer: () -> Footer = { EmptyView() }) {
        self.id = id
        self.header = AnyView(header())
        self.cells = cells
        self.footer = AnyView(footer())
    }

}
