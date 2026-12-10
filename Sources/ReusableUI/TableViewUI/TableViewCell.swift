//
//  TableViewCell.swift
//
//
//  Created by Navneet Verma on 10/27/20.
//

import SwiftUI

/// Renders a `ListRow`, wrapping tappable rows in a button.
public struct ListRowView: View {

    let row: ListRow

    public init(row: ListRow) {
        self.row = row
    }

    public var body: some View {
        if let didTap = row.didTap {
            Button(action: didTap) {
                content
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
        } else {
            content
        }
    }

    @ViewBuilder
    private var content: some View {
        switch row.kind {
        case let .cell(title, accessory, _):
            TitleRow(title: title, accessory: accessory)
        case let .imageCell(title, subtitle, accessory, leadingImage, trailingImage, tintColor, _):
            ImageRow(title: title, subtitle: subtitle, accessory: accessory, leadingImage: leadingImage, trailingImage: trailingImage, tintColor: tintColor)
        case let .detail(title, subtitle, detail, detailImage, accessory, _):
            DetailRow(title: title, subtitle: subtitle, detail: detail, detailImage: detailImage, accessory: accessory)
        case let .subtitle(title, detail, accessory, _):
            SubtitleRow(title: title, detail: detail, accessory: accessory)
        case let .checkmark(title, isOn):
            CheckmarkRow(title: title, isOn: isOn)
        case let .toggle(title, state, rowSubview, isOn):
            ToggleRow(title: title, state: state, rowSubview: rowSubview, isOn: isOn)
        case let .inputField(title, text, placeholder, leadingImage, isSecure, isEditable, maxCharacters, onSubmit):
            TextInputRow(title: title, text: text, placeholder: placeholder, leadingImage: leadingImage, isSecure: isSecure, isEditable: isEditable, maxCharacters: maxCharacters, onSubmit: onSubmit)
        case let .textWithButton(text, buttonTitle, _):
            TextWithButtonRow(text: text, buttonTitle: buttonTitle)
        case let .radioButton(title, detail, isOn):
            ToggleableRow(title: title, detail: detail, isOn: isOn, style: .radio)
        case let .radioPillButton(title, isOn):
            Toggle(title, isOn: isOn)
                .toggleStyle(.radioPill)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
        case let .checkboxButton(title, detail, isOn):
            ToggleableRow(title: title, detail: detail, isOn: isOn, style: .checkbox)
        case let .slider(title, detail, options, selection):
            SliderRow(title: title, detail: detail, options: options, selection: selection)
        case let .timer(title, detail, range, step, value):
            TimerRow(title: title, detail: detail, range: range, step: step, value: value)
        case let .actionRequired(title, subtitle, actionRequired, accessory, _):
            ActionRequiredRow(title: title, subtitle: subtitle, actionRequired: actionRequired, accessory: accessory)
        case let .urgentAction(text, actionTitle, action):
            ActionBannerView(style: .alert, body: text, actionTitle: actionTitle, action: action)
        case let .custom(view, _):
            view
        }
    }

}

/// Trailing accessory for a row.
struct RowAccessoryView: View {

    let accessory: RowAccessory

    var body: some View {
        switch accessory {
        case .none:
            EmptyView()
        case .disclosureIndicator:
            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Color.SS.Grey.light)
                .accessibilityHidden(true)
        case .checkmark:
            Image(systemName: "checkmark")
                .font(.body.weight(.semibold))
                .foregroundStyle(Color.SS.accent)
        }
    }

}
