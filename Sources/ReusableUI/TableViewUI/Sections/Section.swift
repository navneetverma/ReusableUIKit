//
//  Section.swift
//
//
//  Created by Navneet Verma on 10/27/20.
//

import SwiftUI

/// A section of rows in a `DeclarativeList`, with an optional header and footer.
public struct ListSection: Identifiable {

    public let id: AnyHashable
    public var header: HeaderFooterConfiguration?
    public var rows: [ListRow]
    public var footer: HeaderFooterConfiguration?

    public init(id: AnyHashable = UUID(), header: HeaderFooterConfiguration? = nil, rows: [ListRow], footer: HeaderFooterConfiguration? = nil) {
        self.id = id
        self.header = header
        self.rows = rows
        self.footer = footer
    }

}
