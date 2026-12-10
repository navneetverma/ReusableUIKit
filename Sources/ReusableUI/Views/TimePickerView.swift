//
//  TimePickerView.swift
//
//
//  Created by Navneet Verma on 11/16/20.
//

import SwiftUI

/// A wheel picker for a time of day, in steps of `minuteInterval` minutes.
public struct TimePickerView: View {

    /// A time of day without a date.
    public struct Time: Hashable, Sendable {
        public var hour: Int
        public var minute: Int

        public init(hour: Int, minute: Int) {
            self.hour = hour
            self.minute = minute
        }
    }

    @Binding var selection: Time
    let minuteInterval: Int

    public init(selection: Binding<Time>, minuteInterval: Int = 5) {
        self._selection = selection
        self.minuteInterval = max(1, minuteInterval)
    }

    public var body: some View {
        HStack(spacing: 0) {
            Picker("Hour", selection: $selection.hour) {
                ForEach(0..<24, id: \.self) { hour in
                    Text(Self.hourLabel(hour)).tag(hour)
                }
            }
            Picker("Minute", selection: minuteSelection) {
                ForEach(Array(stride(from: 0, to: 60, by: minuteInterval)), id: \.self) { minute in
                    Text(String(format: "%02d", minute)).tag(minute)
                }
            }
        }
        .pickerStyle(.wheel)
        .labelsHidden()
    }

    /// Rounds the bound minute down to the nearest interval so it always matches a wheel row.
    private var minuteSelection: Binding<Int> {
        Binding {
            selection.minute - selection.minute % minuteInterval
        } set: {
            selection.minute = $0
        }
    }

    private static func hourLabel(_ hour: Int) -> String {
        let date = Calendar.current.date(from: DateComponents(hour: hour)) ?? .now
        return date.formatted(.dateTime.hour())
    }

}

extension TimePickerView.Time: LocalizedStringConvertible {

    /// The time formatted in the current locale's short style, e.g. "9:00 AM".
    public var localizedDescription: String? {
        guard let date = Calendar.current.date(from: DateComponents(hour: hour, minute: minute)) else { return nil }
        return date.formatted(date: .omitted, time: .shortened)
    }

}

#Preview {
    @Previewable @State var time = TimePickerView.Time(hour: 9, minute: 0)
    VStack {
        TimePickerView(selection: $time, minuteInterval: 15)
        Text(time.localizedDescription ?? "")
    }
}
