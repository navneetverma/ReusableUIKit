//
//  SliderTableViewCell.swift
//
//
//  Created by Navneet Verma on 2/10/21.
//

import SwiftUI

/// A title and detail above a step slider, with the selected option's image, caption,
/// description and note.
struct SliderRow: View {

    let title: String
    let detail: String?
    let options: [any SliderOptionConvertible]
    @Binding var selection: Int

    private var selectedOption: (any SliderOptionConvertible)? {
        options.indices.contains(selection) ? options[selection] : nil
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .textStyle(.title2)
            if let detail {
                Text(detail)
                    .textStyle(.body4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            HStack(alignment: .bottom, spacing: 20) {
                if let option = selectedOption, option.image != nil || option.imageCaption != nil {
                    VStack(spacing: 4) {
                        option.image?
                            .resizable()
                            .scaledToFit()
                            .frame(width: 25, height: 25)
                        if let caption = option.imageCaption {
                            Text(caption)
                                .textStyle(.message1)
                        }
                    }
                }
                StepSlider(options: options, selection: $selection)
            }
            if let description = selectedOption?.description {
                Text(description)
                    .textStyle(.message1)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let note = selectedOption?.note {
                HStack(spacing: 6) {
                    note.image
                    if let text = note.text {
                        Text(text)
                            .textStyle(.message1)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
        .padding(.vertical, 14)
        .animation(.default, value: selection)
    }

}

/// A title and detail above a centered minutes/seconds stepper.
struct TimerRow: View {

    let title: String
    let detail: String?
    let range: ClosedRange<TimeInterval>
    let step: TimeInterval
    @Binding var value: TimeInterval

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .textStyle(.title2)
            if let detail {
                Text(detail)
                    .textStyle(.body4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            StepTimerControl(value: $value, in: range, step: step)
                .frame(maxWidth: .infinity)
        }
        .padding(.vertical, 16)
    }

}
