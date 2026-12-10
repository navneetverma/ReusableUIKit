//
//  StepTimerControl.swift
//
//
//  Created by Navneet Verma on 1/26/21.
//

import SwiftUI

/// A minutes/seconds duration picker with minus and plus buttons that step by a fixed interval.
public struct StepTimerControl: View {

    @Binding var value: TimeInterval
    let range: ClosedRange<TimeInterval>
    let step: TimeInterval

    public init(value: Binding<TimeInterval>, in range: ClosedRange<TimeInterval>, step: TimeInterval) {
        self._value = value
        self.range = range
        self.step = step
    }

    public var body: some View {
        HStack(spacing: 0) {
            Button {
                value = Self.decremented(value, step: step, range: range)
            } label: {
                Image(value <= range.lowerBound ? "MinusGrey" : "Minus", bundle: .module)
            }
            .disabled(value <= range.lowerBound)
            .accessibilityLabel(Text("Decrease"))
            .padding(.trailing, 24)

            Text(String(Int((value / 60).rounded(.towardZero))))
                .textStyle(.headline1)
                .monospacedDigit()
                .padding(.trailing, 8)
            Text("timer.minutes", bundle: .module)
                .textStyle(.body3)
                .padding(.trailing, 16)
            Text(String(Int(value.truncatingRemainder(dividingBy: 60))))
                .textStyle(.headline1)
                .monospacedDigit()
                .padding(.trailing, 8)
            Text("timer.seconds", bundle: .module)
                .textStyle(.body3)
                .padding(.trailing, 24)

            Button {
                value = Self.incremented(value, step: step, range: range)
            } label: {
                Image(value >= range.upperBound ? "PlusGrey" : "Plus", bundle: .module)
            }
            .disabled(value >= range.upperBound)
            .accessibilityLabel(Text("Increase"))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .contain)
        .accessibilityValue(Text(Duration.seconds(value).formatted(.units(allowed: [.minutes, .seconds], width: .wide))))
    }

    /// Next value up, snapped to a multiple of `step` and clamped to `range`.
    static func incremented(_ value: TimeInterval, step: TimeInterval, range: ClosedRange<TimeInterval>) -> TimeInterval {
        guard value + step < range.upperBound else { return range.upperBound }
        return max(range.lowerBound, value + step - value.truncatingRemainder(dividingBy: step))
    }

    /// Next value down, snapped to a multiple of `step` and clamped to `range`.
    static func decremented(_ value: TimeInterval, step: TimeInterval, range: ClosedRange<TimeInterval>) -> TimeInterval {
        guard value - step > range.lowerBound else { return range.lowerBound }
        let remainder = value.truncatingRemainder(dividingBy: step)
        return min(range.upperBound, value - (remainder == 0 ? step : remainder))
    }

}

#Preview {
    @Previewable @State var duration: TimeInterval = 90
    StepTimerControl(value: $duration, in: 30...300, step: 30)
        .padding()
}
