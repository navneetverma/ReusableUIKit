//
//  CheckBoxButton.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// A square checkbox: slate outline, filled with a white checkmark when on.
///
/// Usage: `Toggle("Remember me", isOn: $remember).toggleStyle(.checkbox)`
public struct CheckboxToggleStyle: ToggleStyle {

    let size: CGFloat
    let lineWidth: CGFloat

    public init(size: CGFloat = 18, lineWidth: CGFloat = 1) {
        self.size = size
        self.lineWidth = lineWidth
    }

    public func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            HStack(spacing: 10) {
                CheckboxShape(isOn: configuration.isOn, lineWidth: lineWidth)
                    .frame(width: size, height: size)
                configuration.label
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(configuration.isOn ? .isSelected : [])
    }

}

/// The drawn box and checkmark.
struct CheckboxShape: View {

    let isOn: Bool
    var lineWidth: CGFloat = 1

    var body: some View {
        let box = RoundedRectangle(cornerRadius: 2)
        ZStack {
            box.fill(isOn ? Color.SS.accent : Color.clear)
            box.strokeBorder(Color.SS.accent, lineWidth: lineWidth)
            if isOn {
                Checkmark()
                    .stroke(Color.SS.Grey.white, style: StrokeStyle(lineWidth: 2, lineCap: .square))
            }
        }
    }

}

/// Checkmark path in unit coordinates, drawn in a rect expanded by 3pt on each side.
private struct Checkmark: Shape {

    func path(in rect: CGRect) -> Path {
        let r = rect.insetBy(dx: -3, dy: -3)
        func point(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
            CGPoint(x: r.minX + r.width * x, y: r.minY + r.height * y)
        }
        var path = Path()
        path.move(to: point(0.27083, 0.54167))
        path.addLine(to: point(0.41667, 0.6875))
        path.addLine(to: point(0.75, 0.35417))
        return path
    }

}

public extension ToggleStyle where Self == CheckboxToggleStyle {

    static var checkbox: CheckboxToggleStyle { CheckboxToggleStyle() }

}

#Preview {
    @Previewable @State var isOn = true
    VStack(alignment: .leading, spacing: 12) {
        Toggle("Checked", isOn: $isOn).toggleStyle(.checkbox)
        Toggle("Unchecked", isOn: .constant(false)).toggleStyle(.checkbox)
    }
    .padding()
}
