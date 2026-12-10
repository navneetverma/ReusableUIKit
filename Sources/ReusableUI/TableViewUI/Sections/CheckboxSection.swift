//
//  CheckboxSection.swift
//
//
//  Created by Navneet Verma on 1/20/21.
//

import SwiftUI

public extension ListSection {

    /// A multi-select section with one checkbox row per case of `Option`.
    static func checkbox<Option: CaseIterable & Hashable & RadioOptionConvertible>(
        id: AnyHashable = UUID(),
        header: HeaderFooterConfiguration? = nil,
        selection: Binding<Set<Option>>,
        footer: HeaderFooterConfiguration? = nil
    ) -> ListSection {
        ListSection(id: id, header: header, rows: Option.allCases.map { option in
            .checkboxButton(id: option, title: option.title, detail: option.description, isOn: selection.contains(option))
        }, footer: footer)
    }

}

extension Binding {

    /// A Boolean binding that's true when the set contains `element`; toggling it inserts or removes `element`.
    ///
    /// Built from a key path rather than get/set closures so element types don't need to be `Sendable`.
    func contains<Element: Hashable>(_ element: Element) -> Binding<Bool> where Value == Set<Element> {
        self[dynamicMember: \Set<Element>.[membership: element]]
    }

}

extension Set {

    /// True when the set contains `element`; setting it inserts or removes `element`.
    subscript(membership element: Element) -> Bool {
        get { contains(element) }
        set {
            if newValue {
                insert(element)
            } else {
                remove(element)
            }
        }
    }

}
