//
//  StepRowView.swift
//
//
//  Created by Navneet Verma on 1/14/21.
//

import SwiftUI

/// A numbered instruction step: a "1" bullet or "STEP 1" label followed by text, images or custom content.
public struct StepRowView: View {

    public enum LabelStyle: Sendable {
        case bullet
        case text
        case none
    }

    public enum Item {
        /// Text that supports Markdown, e.g. `**bold**` renders in medium weight.
        case text(String, TextStyle = StepRowView.defaultTextStyle)
        case image(Image)
        case custom(AnyView)
    }

    public nonisolated static let defaultTextStyle = TextStyle.body1

    let labelStyle: LabelStyle
    let stepIndex: Int
    let items: [Item]
    var labelSpacing: CGFloat = 16
    var itemSpacing: CGFloat = 8

    public init(labelStyle: LabelStyle, stepIndex: Int, items: [Item], labelSpacing: CGFloat = 16, itemSpacing: CGFloat = 8) {
        self.labelStyle = labelStyle
        self.stepIndex = stepIndex
        self.items = items
        self.labelSpacing = labelSpacing
        self.itemSpacing = itemSpacing
    }

    public var body: some View {
        HStack(alignment: .top, spacing: labelStyle == .none ? 0 : labelSpacing) {
            marker
            VStack(alignment: .leading, spacing: itemSpacing) {
                ForEach(items.indices, id: \.self) { index in
                    itemView(items[index])
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    @ViewBuilder
    private var marker: some View {
        switch labelStyle {
        case .bullet:
            Text(String(stepIndex))
                .textStyle(TextStyle.body2.colored(Color.SS.Grey.white))
                .frame(width: 24, height: 24)
                .background(Circle().fill(Color.SS.Grey.basic))
        case .text:
            Text(String(format: "step.format".localized, stepIndex))
                .textStyle(TextStyle.label1.colored(Color.SS.Grey.medium).cased(.uppercase))
                .baselineOffset(-1)
        case .none:
            EmptyView()
        }
    }

    @ViewBuilder
    private func itemView(_ item: Item) -> some View {
        switch item {
        case let .text(text, style):
            // Markdown bold renders in the medium weight of the style's typeface.
            Text(Self.styledMarkdown(text, style: style))
                .textStyle(style)
                .fixedSize(horizontal: false, vertical: true)
        case let .image(image):
            image
                .resizable()
                .scaledToFit()
        case let .custom(view):
            view
        }
    }

    static func styledMarkdown(_ text: String, style: TextStyle) -> AttributedString {
        var attributed = (try? AttributedString(markdown: text)) ?? AttributedString(text)
        for run in attributed.runs where run.inlinePresentationIntent?.contains(.stronglyEmphasized) == true {
            attributed[run.range].font = style.weighted(.medium).font
            attributed[run.range].inlinePresentationIntent?.remove(.stronglyEmphasized)
        }
        return attributed
    }

}

#Preview {
    VStack(alignment: .leading, spacing: 24) {
        StepRowView(labelStyle: .bullet, stepIndex: 1, items: [.text("Open **Settings**.")])
        StepRowView(labelStyle: .text, stepIndex: 2, items: [.text("Tap **Notifications** and turn on alerts."), .image(Image(systemName: "bell.badge"))])
    }
    .padding()
}
