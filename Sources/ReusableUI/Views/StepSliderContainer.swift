//
//  StepSliderContainer.swift
//
//
//  Created by Navneet Verma on 2/10/21.
//

import SwiftUI

/// A slider that snaps to discrete options, with each option's title shown above its step.
public struct StepSlider: View {

    let options: [any SliderOptionConvertible]
    @Binding var selection: Int

    public init(options: [any SliderOptionConvertible], selection: Binding<Int>) {
        self.options = options
        self._selection = selection
    }

    public var body: some View {
        VStack(spacing: 8) {
            titles
            if options.count > 1 {
                Slider(value: sliderValue, in: 0...Double(options.count - 1), step: 1) {
                    Text(options.indices.contains(selection) ? options[selection].title : "")
                }
                .tint(Color.SS.accent)
            }
        }
        .accessibilityElement(children: .contain)
    }

    private var sliderValue: Binding<Double> {
        Binding {
            Double(selection)
        } set: { newValue in
            let index = Int(newValue.rounded())
            if index != selection {
                selection = index
            }
        }
    }

    /// Option titles, each centered over its step and clamped to the slider's edges.
    private var titles: some View {
        StepTitlesLayout(count: options.count) {
            ForEach(options.indices, id: \.self) { index in
                let isSelected = index == selection
                Text(options[index].title)
                    .textStyle(isSelected ? TextStyle.message2.colored(Color.SS.accent) : TextStyle.message1.colored(Color.SS.Grey.medium))
                    .lineLimit(1)
                    .accessibilityHidden(true)
            }
        }
    }

}

/// Places each subview centered at fraction `i / (count - 1)` of the width, kept inside the bounds.
private struct StepTitlesLayout: Layout {

    let count: Int

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let height = subviews.map { $0.sizeThatFits(.unspecified).height }.max() ?? 0
        return CGSize(width: proposal.width ?? subviews.reduce(0) { $0 + $1.sizeThatFits(.unspecified).width }, height: height)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (index, subview) in subviews.enumerated() {
            let size = subview.sizeThatFits(.unspecified)
            let fraction = count > 1 ? CGFloat(index) / CGFloat(count - 1) : 0.5
            let centerX = bounds.minX + bounds.width * fraction
            let x = min(max(centerX - size.width / 2, bounds.minX), bounds.maxX - size.width)
            subview.place(at: CGPoint(x: x, y: bounds.minY), proposal: ProposedViewSize(size))
        }
    }

}

private struct PreviewTextSize: SliderOptionConvertible {
    let title: String
}

#Preview {
    @Previewable @State var selection = 1
    StepSlider(options: ["Small", "Medium", "Large"].map(PreviewTextSize.init), selection: $selection)
        .padding()
}
