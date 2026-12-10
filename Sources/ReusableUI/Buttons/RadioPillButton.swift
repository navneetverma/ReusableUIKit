//
//  RadioPillButton.swift
//
//
//  Created by Navneet Verma on 1/20/21.
//

import SwiftUI

/// A capsule-shaped selectable option. Unselected pills are white with a hairline border; the selected
/// pill is filled dark with a white, medium-weight title.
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
        .foregroundStyle(isSelected ? Color.SS.Grey.white : Color.SS.Grey.dark)
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .background(Capsule().fill(isSelected ? Color.SS.Grey.dark : Color.SS.Grey.white))
        .overlay {
            Capsule()
                .strokeBorder(isSelected || configuration.isPressed ? Color.SS.Grey.dark : Color.SS.Grey.light, lineWidth: 1)
        }
        .contentShape(Capsule())
        .scaleEffect(configuration.isPressed ? 0.96 : 1)
        .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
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
