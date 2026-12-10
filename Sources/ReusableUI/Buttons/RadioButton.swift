//
//  RadioButton.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// A round radio button: slate outline with a filled inner dot when on.
///
/// Tapping a selected radio button leaves it selected; selection moves only when another
/// option is chosen. Usage: `Toggle(option.title, isOn: binding).toggleStyle(.radio)`
public struct RadioToggleStyle: ToggleStyle {

    let size: CGFloat
    let lineWidth: CGFloat
    let innerGap: CGFloat

    public init(size: CGFloat = 20, lineWidth: CGFloat = 1, innerGap: CGFloat = 3) {
        self.size = size
        self.lineWidth = lineWidth
        self.innerGap = innerGap
    }

    public func makeBody(configuration: Configuration) -> some View {
        Button {
            if !configuration.isOn {
                configuration.isOn = true
            }
        } label: {
            HStack(spacing: 10) {
                RadioShape(isOn: configuration.isOn, lineWidth: lineWidth, innerGap: innerGap)
                    .frame(width: size, height: size)
                configuration.label
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(configuration.isOn ? .isSelected : [])
    }

}

/// The drawn outer ring and inner dot.
struct RadioShape: View {

    let isOn: Bool
    var lineWidth: CGFloat = 1
    var innerGap: CGFloat = 3

    var body: some View {
        ZStack {
            Circle()
                .strokeBorder(Color.SS.accent, lineWidth: lineWidth)
            Circle()
                .fill(isOn ? Color.SS.accent : Color.clear)
                .padding(innerGap + lineWidth)
        }
    }

}

public extension ToggleStyle where Self == RadioToggleStyle {

    static var radio: RadioToggleStyle { RadioToggleStyle() }

}

#Preview {
    @Previewable @State var selection = 0
    VStack(alignment: .leading, spacing: 12) {
        ForEach(0..<3) { index in
            Toggle("Option \(index + 1)", isOn: Binding(get: { selection == index }, set: { if $0 { selection = index } }))
                .toggleStyle(.radio)
        }
    }
    .padding()
}
