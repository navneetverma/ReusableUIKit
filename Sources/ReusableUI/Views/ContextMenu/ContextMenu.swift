//
//  ContextMenu.swift
//
//
//  Created by Navneet Verma on 3/4/21.
//

import SwiftUI

/// An option that can be chosen in a `PickerField`.
public protocol PickerMenuOption: Hashable {
    var rawValue: String { get }
}

/// A titled field that opens a menu of options. The border turns red when `hasError` is true.
public struct PickerField<Option: PickerMenuOption>: View {

    let title: String
    let options: [Option]
    @Binding var selection: Option?
    let placeholder: String
    let hasError: Bool

    public init(_ title: String, options: [Option], selection: Binding<Option?>, placeholder: String = "", hasError: Bool = false) {
        self.title = title
        self.options = options
        self._selection = selection
        self.placeholder = placeholder
        self.hasError = hasError
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .textStyle(TextStyle.label1.colored(Color.SS.Grey.medium))
            Menu {
                Picker(title, selection: $selection) {
                    ForEach(options, id: \.self) { option in
                        Text(option.rawValue).tag(Optional(option))
                    }
                }
            } label: {
                HStack {
                    Text(selection?.rawValue ?? placeholder)
                        .textStyle(selection == nil ? TextStyle.body2.colored(Color.SS.Grey.light) : .body2)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Image(systemName: "chevron.down")
                        .foregroundStyle(Color.SS.accent)
                        .frame(width: 35)
                }
                .padding(.leading, 15)
                .padding(.trailing, 5)
                .frame(minHeight: 35)
                .background(RoundedRectangle(cornerRadius: 3).fill(Color.SS.Grey.white))
                .overlay(RoundedRectangle(cornerRadius: 3).strokeBorder(hasError ? Color.SS.Red.base : Color.SS.Grey.light, lineWidth: 1))
            }
            .accessibilityLabel(Text(title))
            .accessibilityValue(Text(selection?.rawValue ?? placeholder))
        }
    }

}

private enum PreviewCategory: String, PickerMenuOption, CaseIterable {
    case work = "Work", personal = "Personal", shopping = "Shopping"
}

#Preview {
    @Previewable @State var category: PreviewCategory?
    PickerField("Category", options: PreviewCategory.allCases, selection: $category, placeholder: "Choose a category")
        .padding()
}
