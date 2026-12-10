//
//  ToggleableTableViewCell.swift
//
//
//  Created by Navneet Verma on 1/20/21.
//

import SwiftUI

/// A radio button or checkbox followed by a title and an optional detail.
struct ToggleableRow: View {

    enum Style {
        case radio
        case checkbox
    }

    let title: String
    let detail: String?
    @Binding var isOn: Bool
    let style: Style

    var body: some View {
        Button {
            // Radio rows only select; checkbox rows toggle.
            isOn = style == .radio ? true : !isOn
        } label: {
            HStack(alignment: .top, spacing: 10) {
                Group {
                    switch style {
                    case .radio: RadioShape(isOn: isOn)
                    case .checkbox: CheckboxShape(isOn: isOn)
                    }
                }
                .frame(width: 20, height: 20)
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .textStyle(.title2)
                    if let detail {
                        Text(detail)
                            .textStyle(.body4)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.vertical, 18)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }

}

/// A title with a checkmark when on. Tapping toggles it.
struct CheckmarkRow: View {

    let title: String
    @Binding var isOn: Bool

    var body: some View {
        Button {
            isOn.toggle()
        } label: {
            TitleRow(title: title, accessory: isOn ? .checkmark : .none)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }

}

/// A title, optional state text and a switch, with optional extra content below.
struct ToggleRow: View {

    let title: String
    let state: ((Bool) -> String)?
    let rowSubview: RowSubview?
    @Binding var isOn: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Toggle(isOn: $isOn) {
                HStack {
                    Text(title)
                        .textStyle(.title2)
                    Spacer(minLength: 8)
                    if let state {
                        Text(state(isOn))
                            .textStyle(.body1)
                    }
                }
            }
            .tint(Color.SS.accent)
            if let rowSubview {
                RowSubviewContent(subview: rowSubview)
            }
        }
        .padding(.vertical, 12)
    }

}
