//
//  RadioPillSection.swift
//
//
//  Created by Navneet Verma on 1/20/21.
//

import SwiftUI

public extension ListSection {

    /// A single-select section with one radio pill row per case of `Option`.
    static func radioPill<Option: CaseIterable & Hashable & RadioOptionConvertible>(
        id: AnyHashable = UUID(),
        header: HeaderFooterConfiguration? = nil,
        selection: Binding<Option>,
        footer: HeaderFooterConfiguration? = nil
    ) -> ListSection {
        ListSection(id: id, header: header, rows: Option.allCases.map { option in
            .radioPillButton(id: option, title: option.title, isOn: selection.isSelected(option))
        }, footer: footer)
    }

}
