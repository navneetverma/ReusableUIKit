//
//  MilestoneBubbleView.swift
//
//
//  Created by Navneet Verma on 12/1/20.
//

import SwiftUI

/// A capsule showing a milestone's icon, title and body, with a checkmark badge when completed.
public struct MilestoneBubbleView: View {

    let title: String
    let details: String
    let icon: Image
    let isCompleted: Bool

    public init(title: String, body: String, icon: Image, isCompleted: Bool) {
        self.title = title
        self.details = body
        self.icon = icon
        self.isCompleted = isCompleted
    }

    private var tint: Color {
        isCompleted ? Color.SS.accent : Color.SS.Grey.medium
    }

    public var body: some View {
        HStack(spacing: 0) {
            icon
                .renderingMode(.template)
                .foregroundStyle(tint)
                .frame(width: 43, alignment: .leading)
                .padding(.leading, 24)
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .textStyle(.body2)
                Text(details)
                    .textStyle(.body4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.trailing, 8)
        }
        .padding(.vertical, 8)
        .frame(minHeight: 70)
        .background(Capsule().fill(tint.opacity(0.1)))
        .overlay(alignment: .topTrailing) {
            if isCompleted {
                Image("MilestoneCompleteIcon", bundle: .module)
                    .accessibilityLabel(Text("Completed"))
            }
        }
        .accessibilityElement(children: .combine)
    }

}

#Preview {
    VStack(spacing: 16) {
        MilestoneBubbleView(title: "Account created", body: "You're signed in and ready to go", icon: Image(systemName: "person.crop.circle"), isCompleted: true)
        MilestoneBubbleView(title: "Profile", body: "Add a photo and a short bio", icon: Image(systemName: "person.text.rectangle"), isCompleted: false)
    }
    .padding()
}
