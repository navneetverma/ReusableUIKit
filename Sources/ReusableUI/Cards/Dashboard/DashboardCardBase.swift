//
//  DashboardCardBase.swift
//
//
//  Created by Navneet Verma on 11/30/20.
//

import SwiftUI

/// The shared dashboard card look: 3pt corners and a soft drop shadow.
struct DashboardCardModifier: ViewModifier {

    let background: Color

    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: 3)
                    .fill(background)
                    .shadow(color: .black.opacity(0.11), radius: 2, x: 1, y: 2)
            )
    }

}

public extension View {

    /// Styles the view as a dashboard card.
    func dashboardCard(background: Color = Color.SS.Grey.white) -> some View {
        modifier(DashboardCardModifier(background: background))
    }

}
