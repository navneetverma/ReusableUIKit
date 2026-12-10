//
//  CyclingPillLabel.swift
//
//
//  Created by Navneet Verma on 11/19/20.
//

import SwiftUI

/// A pill-shaped label that shows one value from a list. The caller advances `index`
/// (see `nextIndex(after:count:cycles:)`).
public struct CyclingPillLabel: View {

    let values: [String]
    let index: Int
    let style: TextStyle
    let backgroundColor: Color

    public init(values: [String],
                index: Int,
                style: TextStyle = TextStyle.label1.colored(Color.SS.Grey.white),
                backgroundColor: Color = Color.SS.accent) {
        self.values = values
        self.index = index
        self.style = style
        self.backgroundColor = backgroundColor
    }

    public var body: some View {
        Text(values.indices.contains(index) ? values[index] : "")
            .textStyle(style)
            .multilineTextAlignment(.center)
            .contentTransition(.opacity)
            .animation(.default, value: index)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .frame(minWidth: 44, minHeight: 36)
            .background(Capsule().fill(backgroundColor.opacity(0.6)))
    }

    /// The index after `index`: wraps to 0 when `cycles` is true, otherwise stays on the last value.
    public static func nextIndex(after index: Int, count: Int, cycles: Bool) -> Int {
        guard count > 0 else { return 0 }
        return cycles ? (index + 1) % count : min(index + 1, count - 1)
    }

    /// The index before `index`: wraps to the last value when `cycles` is true, otherwise stays on 0.
    public static func previousIndex(before index: Int, count: Int, cycles: Bool) -> Int {
        guard count > 0 else { return 0 }
        return cycles ? (index - 1 + count) % count : max(index - 1, 0)
    }

}

#Preview {
    @Previewable @State var index = 0
    let values = ["Loading…", "Syncing your data…", "Almost done…"]
    CyclingPillLabel(values: values, index: index)
        .onTapGesture { index = CyclingPillLabel.nextIndex(after: index, count: values.count, cycles: true) }
        .padding()
}
