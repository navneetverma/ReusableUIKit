//
//  Row.swift
//
//
//  Created by Navneet Verma on 10/27/20.
//

import SwiftUI

/// Trailing accessory shown on a list row.
public enum RowAccessory: Sendable {
    case none
    case disclosureIndicator
    case checkmark
}

/// One row in a `DeclarativeList`. Create rows with the static factory methods, e.g. `.toggle(title:isOn:)`.
public struct ListRow: Identifiable {

    public enum Kind {
        case cell(title: String, accessory: RowAccessory, didTap: (() -> Void)?)
        case imageCell(title: String, subtitle: String?, accessory: RowAccessory, leadingImage: Image?, trailingImage: Image?, tintColor: Color?, didTap: (() -> Void)?)
        case detail(title: String, subtitle: String?, detail: String, detailImage: Image?, accessory: RowAccessory, didTap: (() -> Void)?)
        case subtitle(title: String, detail: String, accessory: RowAccessory, didTap: (() -> Void)?)
        case checkmark(title: String, isOn: Binding<Bool>)
        case toggle(title: String, state: ((Bool) -> String)?, rowSubview: RowSubview?, isOn: Binding<Bool>)
        case inputField(title: String, text: Binding<String>, placeholder: String, leadingImage: Image?, isSecure: Bool, isEditable: Bool, maxCharacters: Int?, onSubmit: (() -> Void)?)
        case textWithButton(text: String, buttonTitle: String, didTap: (() -> Void)?)
        case radioButton(title: String, detail: String?, isOn: Binding<Bool>)
        case radioPillButton(title: String, isOn: Binding<Bool>)
        case checkboxButton(title: String, detail: String?, isOn: Binding<Bool>)
        case slider(title: String, detail: String?, options: [any SliderOptionConvertible], selection: Binding<Int>)
        case timer(title: String, detail: String?, range: ClosedRange<TimeInterval>, step: TimeInterval, value: Binding<TimeInterval>)
        case actionRequired(title: String, subtitle: String, actionRequired: Bool, accessory: RowAccessory, didTap: (() -> Void)?)
        case urgentAction(text: String, actionTitle: String, action: (() -> Void)?)
        case custom(content: AnyView, didTap: (() -> Void)?)
    }

    public let id: AnyHashable
    public let kind: Kind

    public init(id: AnyHashable, kind: Kind) {
        self.id = id
        self.kind = kind
    }

    /// The action run when the whole row is tapped, if any.
    var didTap: (() -> Void)? {
        switch kind {
        case let .cell(_, _, didTap),
             let .imageCell(_, _, _, _, _, _, didTap),
             let .detail(_, _, _, _, _, didTap),
             let .subtitle(_, _, _, didTap),
             let .textWithButton(_, _, didTap),
             let .actionRequired(_, _, _, _, didTap),
             let .custom(_, didTap):
            return didTap
        case .checkmark, .toggle, .inputField, .radioButton, .radioPillButton, .checkboxButton, .slider, .timer, .urgentAction:
            return nil
        }
    }

}

// MARK: - Factory methods

public extension ListRow {

    static func cell(id: AnyHashable? = nil, title: String, accessory: RowAccessory = .none, didTap: (() -> Void)? = nil) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .cell(title: title, accessory: accessory, didTap: didTap))
    }

    static func imageCell(id: AnyHashable? = nil, title: String, subtitle: String? = nil, accessory: RowAccessory = .none, leadingImage: Image? = nil, trailingImage: Image? = nil, tintColor: Color? = nil, didTap: (() -> Void)? = nil) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .imageCell(title: title, subtitle: subtitle, accessory: accessory, leadingImage: leadingImage, trailingImage: trailingImage, tintColor: tintColor, didTap: didTap))
    }

    static func detail(id: AnyHashable? = nil, title: String, subtitle: String? = nil, detail: String, detailImage: Image? = nil, accessory: RowAccessory = .none, didTap: (() -> Void)? = nil) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .detail(title: title, subtitle: subtitle, detail: detail, detailImage: detailImage, accessory: accessory, didTap: didTap))
    }

    /// A detail row with a card brand image next to the detail text (formerly `CreditCardTableViewCell`).
    static func creditCard(id: AnyHashable? = nil, title: String, detail: String, cardImage: Image, accessory: RowAccessory = .none, didTap: (() -> Void)? = nil) -> ListRow {
        .detail(id: id, title: title, detail: detail, detailImage: cardImage, accessory: accessory, didTap: didTap)
    }

    static func subtitle(id: AnyHashable? = nil, title: String, detail: String, accessory: RowAccessory = .none, didTap: (() -> Void)? = nil) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .subtitle(title: title, detail: detail, accessory: accessory, didTap: didTap))
    }

    static func checkmark(id: AnyHashable? = nil, title: String, isOn: Binding<Bool>) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .checkmark(title: title, isOn: isOn))
    }

    /// A switch row. `state` returns the text shown next to the switch, e.g. "On" / "Off".
    static func toggle(id: AnyHashable? = nil, title: String, state: ((Bool) -> String)? = nil, rowSubview: RowSubview? = nil, isOn: Binding<Bool>) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .toggle(title: title, state: state, rowSubview: rowSubview, isOn: isOn))
    }

    static func inputField(id: AnyHashable? = nil, title: String, text: Binding<String>, placeholder: String = "", leadingImage: Image? = nil, isSecure: Bool = false, isEditable: Bool = true, maxCharacters: Int? = nil, onSubmit: (() -> Void)? = nil) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .inputField(title: title, text: text, placeholder: placeholder, leadingImage: leadingImage, isSecure: isSecure, isEditable: isEditable, maxCharacters: maxCharacters, onSubmit: onSubmit))
    }

    static func textWithButton(id: AnyHashable? = nil, text: String, buttonTitle: String, didTap: (() -> Void)? = nil) -> ListRow {
        ListRow(id: id ?? AnyHashable(text), kind: .textWithButton(text: text, buttonTitle: buttonTitle, didTap: didTap))
    }

    static func radioButton(id: AnyHashable? = nil, title: String, detail: String? = nil, isOn: Binding<Bool>) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .radioButton(title: title, detail: detail, isOn: isOn))
    }

    static func radioPillButton(id: AnyHashable? = nil, title: String, isOn: Binding<Bool>) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .radioPillButton(title: title, isOn: isOn))
    }

    static func checkboxButton(id: AnyHashable? = nil, title: String, detail: String? = nil, isOn: Binding<Bool>) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .checkboxButton(title: title, detail: detail, isOn: isOn))
    }

    static func slider(id: AnyHashable? = nil, title: String, detail: String? = nil, options: [any SliderOptionConvertible], selection: Binding<Int>) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .slider(title: title, detail: detail, options: options, selection: selection))
    }

    static func timer(id: AnyHashable? = nil, title: String, detail: String? = nil, range: ClosedRange<TimeInterval>, step: TimeInterval, value: Binding<TimeInterval>) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .timer(title: title, detail: detail, range: range, step: step, value: value))
    }

    static func actionRequired(id: AnyHashable? = nil, title: String, subtitle: String, actionRequired: Bool, accessory: RowAccessory = .none, didTap: (() -> Void)? = nil) -> ListRow {
        ListRow(id: id ?? AnyHashable(title), kind: .actionRequired(title: title, subtitle: subtitle, actionRequired: actionRequired, accessory: accessory, didTap: didTap))
    }

    static func urgentAction(id: AnyHashable? = nil, text: String, actionTitle: String, action: (() -> Void)? = nil) -> ListRow {
        ListRow(id: id ?? AnyHashable(text), kind: .urgentAction(text: text, actionTitle: actionTitle, action: action))
    }

    static func custom<Content: View>(id: AnyHashable, didTap: (() -> Void)? = nil, @ViewBuilder content: () -> Content) -> ListRow {
        ListRow(id: id, kind: .custom(content: AnyView(content()), didTap: didTap))
    }

}
