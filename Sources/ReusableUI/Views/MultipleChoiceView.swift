//
//  MultipleChoiceView.swift
//
//
//  Created by Navneet Verma on 11/16/20.
//

import SwiftUI

/// A row of equal-width circular buttons for choosing one or more options.
public struct MultipleChoiceView<Option: Hashable & LocalizedStringConvertible>: View {

    let options: [Option]
    @Binding var selection: [Option]
    let allowsMultipleSelection: Bool
    let spacing: CGFloat

    @Environment(\.isEnabled) private var isEnabled

    public init(options: [Option], selection: Binding<[Option]>, allowsMultipleSelection: Bool = true, spacing: CGFloat = 8) {
        self.options = options
        self._selection = selection
        self.allowsMultipleSelection = allowsMultipleSelection
        self.spacing = spacing
    }

    public var body: some View {
        HStack(spacing: spacing) {
            ForEach(options, id: \.self) { option in
                let isSelected = selection.contains(option)
                Button(option.localizedDescription ?? "") {
                    toggle(option)
                }
                .buttonStyle(ChoiceCircleButtonStyle(isSelected: isSelected))
                // In single-select mode, fade the options that aren't chosen.
                .opacity(!allowsMultipleSelection && !selection.isEmpty && !isSelected ? 0.6 : 1)
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .frame(maxWidth: .infinity)
        .opacity(isEnabled ? 1 : 0.6)
        .onChange(of: allowsMultipleSelection) { _, allowsMultiple in
            if !allowsMultiple, selection.count > 1 {
                selection = Array(selection.prefix(1))
            }
        }
    }

    private func toggle(_ option: Option) {
        if let index = selection.firstIndex(of: option) {
            selection.remove(at: index)
        } else if allowsMultipleSelection {
            selection.append(option)
        } else {
            selection = [option]
        }
    }

}

private struct ChoiceCircleButtonStyle: ButtonStyle {

    let isSelected: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(TextStyle.body2.font)
            .minimumScaleFactor(0.5)
            .lineLimit(1)
            .foregroundStyle(isSelected ? Color.SS.Grey.white : Color.SS.accent)
            .padding(11)
            .frame(minWidth: 44, maxWidth: .infinity, minHeight: 44)
            .aspectRatio(1, contentMode: .fit)
            .background(Circle().fill(backgroundColor(isPressed: configuration.isPressed)))
            .overlay(Circle().strokeBorder(Color.SS.accent, lineWidth: 1))
            .contentShape(Circle())
    }

    private func backgroundColor(isPressed: Bool) -> Color {
        switch (isSelected, isPressed) {
        case (false, false): Color.SS.Grey.white
        case (false, true): Color.SS.Grey.light
        case (true, false): Color.SS.accent
        case (true, true): Color.SS.accentPressed
        }
    }

}

private enum PreviewDay: String, CaseIterable, LocalizedStringConvertible {
    case mon = "M", tue = "T", wed = "W", thu = "Th", fri = "F"
    var localizedDescription: String? { rawValue }
}

#Preview {
    @Previewable @State var days: [PreviewDay] = [.mon, .wed]
    MultipleChoiceView(options: PreviewDay.allCases, selection: $days)
        .padding()
}
