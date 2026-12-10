//
//  RadioGroupView.swift
//
//
//  Created by Navneet Verma on 1/21/21.
//

import SwiftUI

/// A scrolling, single-select group of options. Tapping the selected option deselects it.
/// Options render as radio pills by default; pass `content` to customize each option.
public struct RadioGroupView<Option: Hashable & RadioOptionConvertible, OptionContent: View>: View {

    let axis: Axis
    let options: [Option]
    @Binding var selection: Option?
    let spacing: CGFloat
    let content: (Option, Binding<Bool>) -> OptionContent

    @Environment(\.isEnabled) private var isEnabled

    public init(axis: Axis = .horizontal,
                options: [Option],
                selection: Binding<Option?>,
                spacing: CGFloat = 16,
                @ViewBuilder content: @escaping (Option, Binding<Bool>) -> OptionContent) {
        self.axis = axis
        self.options = options
        self._selection = selection
        self.spacing = spacing
        self.content = content
    }

    public var body: some View {
        ScrollView(axis == .horizontal ? .horizontal : .vertical, showsIndicators: false) {
            let layout = axis == .horizontal
                ? AnyLayout(HStackLayout(spacing: spacing))
                : AnyLayout(VStackLayout(alignment: .leading, spacing: spacing))
            layout {
                ForEach(options, id: \.self) { option in
                    content(option, isSelected(option))
                }
            }
            .padding(.horizontal, 24)
        }
        .scrollBounceBehavior(.basedOnSize)
        .opacity(isEnabled ? 1 : 0.6)
    }

    private func isSelected(_ option: Option) -> Binding<Bool> {
        Binding {
            selection == option
        } set: { isOn in
            selection = isOn ? option : nil
        }
    }

}

public extension RadioGroupView where OptionContent == AnyView {

    /// A group that renders each option as a radio pill.
    init(axis: Axis = .horizontal, options: [Option], selection: Binding<Option?>, spacing: CGFloat = 16) {
        self.init(axis: axis, options: options, selection: selection, spacing: spacing) { option, isOn in
            AnyView(Toggle(option.title, isOn: isOn).toggleStyle(.radioPill))
        }
    }

}

public extension RadioGroupView where Option: CaseIterable, Option.AllCases == [Option], OptionContent == AnyView {

    /// A group with one radio pill per case.
    init(axis: Axis = .horizontal, selection: Binding<Option?>, spacing: CGFloat = 16) {
        self.init(axis: axis, options: Option.allCases, selection: selection, spacing: spacing)
    }

}

private enum PreviewFrequency: String, CaseIterable, RadioOptionConvertible {
    case daily, weekly, monthly
    var title: String { rawValue.capitalized }
    var description: String? { nil }
}

#Preview {
    @Previewable @State var frequency: PreviewFrequency? = .weekly
    RadioGroupView(selection: $frequency)
}
