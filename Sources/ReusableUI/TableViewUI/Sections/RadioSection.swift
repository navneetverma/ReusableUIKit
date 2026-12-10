//
//  RadioSection.swift
//
//
//  Created by Navneet Verma on 1/20/21.
//

import SwiftUI

public extension ListSection {

    /// A single-select section with one radio button row per case of `Option`.
    static func radio<Option: CaseIterable & Hashable & RadioOptionConvertible>(
        id: AnyHashable = UUID(),
        header: HeaderFooterConfiguration? = nil,
        selection: Binding<Option>,
        footer: HeaderFooterConfiguration? = nil
    ) -> ListSection {
        ListSection(id: id, header: header, rows: Option.allCases.map { option in
            .radioButton(id: option, title: option.title, detail: option.description, isOn: selection.isSelected(option))
        }, footer: footer)
    }

}

extension Binding where Value: Hashable {

    /// A Boolean binding that's true when this value equals `option`; setting it to true selects `option`.
    ///
    /// Built from a key path rather than get/set closures so option types don't need to be `Sendable`.
    func isSelected(_ option: Value) -> Binding<Bool> {
        self[dynamicMember: \Value.[selecting: option]]
    }

}

extension Hashable {

    /// True when `self` equals `option`; setting it to true assigns `option` (setting false does nothing).
    subscript(selecting option: Self) -> Bool {
        get { self == option }
        set { if newValue { self = option } }
    }

}
