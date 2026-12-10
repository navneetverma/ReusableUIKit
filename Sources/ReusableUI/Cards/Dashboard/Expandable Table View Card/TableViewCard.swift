//
//  TableViewCard.swift
//
//
//  Created by Navneet Verma on 11/30/20.
//

import SwiftUI

/// A dashboard card listing rows, showing the first `collapsedCount` until expanded with a "show more" row.
public struct TableViewCard<Item: Identifiable, Row: View>: View {

    let items: [Item]
    let collapsedCount: Int
    @Binding var isExpanded: Bool
    let toggleTitle: (_ isExpanded: Bool) -> String
    let onSelect: ((Item) -> Void)?
    let row: (Item) -> Row

    public init(items: [Item],
                collapsedCount: Int,
                isExpanded: Binding<Bool>,
                toggleTitle: @escaping (_ isExpanded: Bool) -> String = { $0 ? "Show less" : "Show more" },
                onSelect: ((Item) -> Void)? = nil,
                @ViewBuilder row: @escaping (Item) -> Row) {
        self.items = items
        self.collapsedCount = collapsedCount
        self._isExpanded = isExpanded
        self.toggleTitle = toggleTitle
        self.onSelect = onSelect
        self.row = row
    }

    private var visibleItems: ArraySlice<Item> {
        isExpanded ? items[...] : items.prefix(collapsedCount)
    }

    public var body: some View {
        VStack(spacing: 0) {
            ForEach(visibleItems) { item in
                Group {
                    if let onSelect {
                        Button { onSelect(item) } label: { row(item).contentShape(Rectangle()) }
                            .buttonStyle(.plain)
                    } else {
                        row(item)
                    }
                }
                Divider()
            }
            if items.count > collapsedCount {
                Button {
                    withAnimation { isExpanded.toggle() }
                } label: {
                    Text(toggleTitle(isExpanded))
                        .font(.system(size: 15, weight: .light))
                        .foregroundStyle(Color.SS.defaultText)
                        .frame(maxWidth: .infinity, minHeight: 36)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 3))
        .dashboardCard()
    }

}

private struct PreviewFolder: Identifiable {
    let id = UUID()
    let name: String
}

#Preview {
    @Previewable @State var isExpanded = false
    let folders = ["Inbox", "Today", "Upcoming", "Projects", "Archive"].map(PreviewFolder.init)
    TableViewCard(items: folders, collapsedCount: 3, isExpanded: $isExpanded) { folder in
        Text(folder.name)
            .textStyle(.title2)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .padding(.horizontal, 24)
    }
    .padding()
}
