//
//  TableViewController.swift
//
//
//  Created by Navneet Verma on 10/27/20.
//

import SwiftUI

/// A list built from `ListSection`s on the design-system background, with 24pt row insets.
///
/// ```swift
/// DeclarativeList(sections: [
///     ListSection(header: .text("Notifications"), rows: [
///         .toggle(title: "Push notifications", isOn: $pushNotifications),
///         .cell(title: "Sounds", accessory: .disclosureIndicator) { showSounds = true }
///     ])
/// ])
/// ```
public struct DeclarativeList: View {

    public enum Style: Sendable {
        case plain
        case grouped
        case insetGrouped
    }

    let sections: [ListSection]
    let style: Style

    public init(sections: [ListSection], style: Style = .grouped) {
        self.sections = sections
        self.style = style
    }

    public var body: some View {
        List {
            ForEach(sections) { section in
                Section {
                    ForEach(section.rows) { row in
                        ListRowView(row: row)
                            .listRowInsets(rowInsets(for: row))
                            .listRowBackground(Color.SS.Grey.white)
                            .alignmentGuide(.listRowSeparatorLeading) { _ in 24 }
                    }
                } header: {
                    headerFooter(section.header, isFooter: false)
                } footer: {
                    headerFooter(section.footer, isFooter: true)
                }
            }
        }
        .modifier(DeclarativeListStyleModifier(style: style))
        .scrollContentBackground(.hidden)
        .background(Color.SS.listBackground)
    }

    @ViewBuilder
    private func headerFooter(_ configuration: HeaderFooterConfiguration?, isFooter: Bool) -> some View {
        if let configuration {
            let view = HeaderFooterView(configuration: configuration, isFooter: isFooter)
            if view.isEdgeToEdge {
                view.listRowInsets(EdgeInsets())
            } else {
                view
            }
        }
    }

    private func rowInsets(for row: ListRow) -> EdgeInsets {
        if case .urgentAction = row.kind {
            return EdgeInsets()
        }
        return EdgeInsets(top: 0, leading: 24, bottom: 0, trailing: 24)
    }

}

private struct DeclarativeListStyleModifier: ViewModifier {

    let style: DeclarativeList.Style

    func body(content: Content) -> some View {
        switch style {
        case .plain: content.listStyle(.plain)
        case .grouped: content.listStyle(.grouped)
        case .insetGrouped: content.listStyle(.insetGrouped)
        }
    }

}

private enum PreviewAppearance: String, CaseIterable, Hashable, RadioOptionConvertible {
    case light, dark, system
    var title: String { rawValue.capitalized }
    var description: String? { self == .system ? "Follows your system appearance." : nil }
}

#Preview {
    @Previewable @State var alerts = true
    @Previewable @State var name = "Work Phone"
    @Previewable @State var appearance = PreviewAppearance.system
    @Previewable @State var delay: TimeInterval = 60
    DeclarativeList(sections: [
        ListSection(header: .poiBanner("Your subscription expires in 3 days.", style: .warning, buttonTitle: "Renew", action: {}), rows: [
            .toggle(title: "Push notifications", state: { $0 ? "On" : "Off" }, isOn: $alerts),
            .inputField(title: "Name", text: $name, maxCharacters: 14),
            .detail(title: "Plan", detail: "Pro"),
            .imageCell(title: "Storage", subtitle: "85% used", trailingImage: Image(systemName: "externaldrive"), tintColor: Color.SS.accent),
            .actionRequired(title: "Email", subtitle: "Not verified", actionRequired: true, accessory: .disclosureIndicator) {}
        ], footer: .text("You can change these preferences at any time.")),
        .radio(header: .text("Appearance"), selection: $appearance),
        ListSection(header: .textWithImage("Security", image: Image(systemName: "lock")), rows: [
            .timer(title: "Auto-lock", range: 30...240, step: 30, value: $delay),
            .urgentAction(text: "Verify your email to finish setting up your account.", actionTitle: "Verify") {}
        ])
    ])
}
