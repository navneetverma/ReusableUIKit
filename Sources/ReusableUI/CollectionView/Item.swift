//
//  Item.swift
//
//
//  Created by Navneet Verma on 3/2/21.
//

import SwiftUI

/// One cell in a `DeclarativeGrid`.
public struct GridCell: Identifiable {

    public let id: AnyHashable
    let content: AnyView
    let onSelect: (() -> Void)?

    public init<Content: View>(id: AnyHashable, onSelect: (() -> Void)? = nil, @ViewBuilder content: () -> Content) {
        self.id = id
        self.content = AnyView(content())
        self.onSelect = onSelect
    }

}
