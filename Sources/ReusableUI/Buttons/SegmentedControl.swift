//
//  SegmentedControl.swift
//
//
//  Created by Navneet Verma on 4/1/20.
//

import SwiftUI

/// A capsule segmented control with a sliding white thumb on a grey track. Segments can show an image above the title.
public struct SegmentedControl: View {

    public struct Segment: Sendable {
        public var title: String
        public var image: Image?

        public init(_ title: String, image: Image? = nil) {
            self.title = title
            self.image = image
        }
    }

    @Binding var selection: Int
    let segments: [Segment]

    @Namespace private var thumbNamespace

    private static let inset: CGFloat = 2

    public init(selection: Binding<Int>, titles: [String]) {
        self._selection = selection
        self.segments = titles.map { Segment($0) }
    }

    public init(selection: Binding<Int>, segments: [Segment]) {
        self._selection = selection
        self.segments = segments
    }

    private var hasImages: Bool {
        segments.contains { $0.image != nil }
    }

    private var height: CGFloat {
        hasImages ? 56 : 36
    }

    public var body: some View {
        HStack(spacing: 0) {
            ForEach(segments.indices, id: \.self) { index in
                segmentButton(at: index)
            }
        }
        .padding(Self.inset)
        .frame(minHeight: height)
        .background(Capsule().fill(Color.SS.Grey.basic))
        .animation(.easeInOut(duration: 0.2), value: selection)
    }

    private func segmentButton(at index: Int) -> some View {
        let segment = segments[index]
        let isSelected = index == selection
        let style: TextStyle = isSelected ? TextStyle.body3.weighted(.medium) : TextStyle.body3.colored(Color.SS.Grey.medium)
        return Button {
            selection = index
        } label: {
            VStack(spacing: 0) {
                segment.image?
                    .renderingMode(.template)
                Text(segment.title)
                    .lineLimit(1)
            }
            .font(style.font)
            .foregroundStyle(style.color)
            // Fill the track height (minus its inset) without growing vertically.
            .frame(maxWidth: .infinity, minHeight: height - Self.inset * 2)
            .background {
                if isSelected {
                    Capsule()
                        .fill(Color.SS.Grey.white)
                        .shadow(color: .black.opacity(0.12), radius: 4, y: 2)
                        .matchedGeometryEffect(id: "thumb", in: thumbNamespace)
                }
            }
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

}

#Preview {
    @Previewable @State var selection = 0
    @Previewable @State var imageSelection = 1
    VStack(spacing: 24) {
        SegmentedControl(selection: $selection, titles: ["Day", "Week", "Month"])
        SegmentedControl(selection: $imageSelection, segments: [
            .init("List", image: Image(systemName: "list.bullet")),
            .init("Grid", image: Image(systemName: "square.grid.2x2")),
            .init("Map", image: Image(systemName: "map"))
        ])
    }
    .padding()
}
