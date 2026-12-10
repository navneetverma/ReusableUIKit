//
//  ChecklistTableViewDataSource.swift
//
//
//  Created by Navneet Verma on 11/16/20.
//

import SwiftUI

public extension ListSection {

    /// A section of checkmark rows, one per case of `Option`.
    ///
    /// With `allowsMultipleSelection` false, checking a row unchecks the others.
    static func checklist<Option: CaseIterable & Hashable & CustomStringConvertible>(
        id: AnyHashable = UUID(),
        header: HeaderFooterConfiguration? = nil,
        selection: Binding<Set<Option>>,
        allowsMultipleSelection: Bool = true,
        footer: HeaderFooterConfiguration? = nil
    ) -> ListSection {
        ListSection(id: id, header: header, rows: Option.allCases.map { option in
            .checkmark(id: option, title: option.description, isOn: allowsMultipleSelection
                ? selection.contains(option)
                : selection[dynamicMember: \Set<Option>.[exclusiveMembership: option]])
        }, footer: footer)
    }

}

extension Set {

    /// True when the set contains `element`; setting it replaces the set with just `element`, or empties it.
    subscript(exclusiveMembership element: Element) -> Bool {
        get { contains(element) }
        set { self = newValue ? [element] : [] }
    }

}
