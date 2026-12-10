//
//  RadioPillButton.swift
//
//
//  Created by Navneet Verma on 1/20/21.
//

import SwiftUI

/// A capsule-shaped selectable option. Selected pills use a medium-weight title and a 2pt slate border.
///
/// Usage: `Toggle(option.title, isOn: binding).toggleStyle(.radioPill)`
public struct RadioPillToggleStyle: ToggleStyle {

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            configuration.label
        }
        .buttonStyle(RadioPillButtonStyle(isSelected: configuration.isOn))
        .accessibilityAddTraits(configuration.isOn ? .isSelected : [])
    }

}

private struct RadioPillButtonStyle: ButtonStyle {

    let isSelected: Bool

    func makeBody(configuration: Configuration) -> some View {
        // Lay out both weights so the width doesn't change when selection changes.
        ZStack {
            configuration.label
                .font(TextStyle.title2.weighted(.medium).font)
                .hidden()
            configuration.label
                .font(TextStyle.title2.weighted(isSelected ? .medium : .regular).font)
        }
        .foregroundStyle(configuration.isPressed ? Color.SS.accentPressed : Color.SS.accent)
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .background(Capsule().fill(Color.SS.Grey.white))
        .overlay {
            Capsule()
                .strokeBorder(isSelected ? Color.SS.accent : Color.SS.Grey.light, lineWidth: isSelected ? 2 : 1)
        }
        .contentShape(Capsule())
    }

}

public extension ToggleStyle where Self == RadioPillToggleStyle {

    static var radioPill: RadioPillToggleStyle { RadioPillToggleStyle() }

}

#Preview {
    @Previewable @State var selection = "Daily"
    HStack {
        ForEach(["Daily", "Weekly", "Monthly"], id: \.self) { option in
            Toggle(option, isOn: Binding(get: { selection == option }, set: { if $0 { selection = option } }))
                .toggleStyle(.radioPill)
        }
    }
    .padding()
}
