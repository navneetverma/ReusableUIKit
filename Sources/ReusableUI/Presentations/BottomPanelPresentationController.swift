//
//  BottomPanelPresentationController.swift
//
//
//  Created by Navneet Verma on 12/2/20.
//

import SwiftUI

/// Height of a bottom panel.
public enum BottomPanelHeight: Sendable, Equatable {
    /// 75% of the screen.
    case `default`
    /// A fixed height in points.
    case custom(CGFloat)
    /// Sized to fit the content.
    case automatic
}

private struct BottomPanelModifier<PanelContent: View>: ViewModifier {

    @Binding var isPresented: Bool
    let height: BottomPanelHeight
    let panelContent: () -> PanelContent

    @State private var measuredHeight: CGFloat = 300

    func body(content: Content) -> some View {
        content
            .sheet(isPresented: $isPresented) {
                panelContent()
                    .onGeometryChange(for: CGFloat.self) { $0.size.height } action: { newHeight in
                        if height == .automatic, newHeight > 0 {
                            measuredHeight = newHeight
                        }
                    }
                    .presentationDetents([detent])
                    .presentationCornerRadius(20)
                    .presentationDragIndicator(.hidden)
                    .modifier(FormSizing())
            }
    }

    private var detent: PresentationDetent {
        switch height {
        case .default: .fraction(0.75)
        case let .custom(value): .height(value)
        case .automatic: .height(measuredHeight)
        }
    }

}

/// On regular-width screens (such as iPad), shows a floating form-sized panel instead of a full-width sheet (iOS 18+).
private struct FormSizing: ViewModifier {

    func body(content: Content) -> some View {
        if #available(iOS 18, *) {
            content.presentationSizing(.form)
        } else {
            content
        }
    }

}

public extension View {

    /// Presents `content` in a bottom panel with 20pt corners. Tapping outside or swiping down dismisses it.
    func bottomPanel<Content: View>(isPresented: Binding<Bool>,
                                    height: BottomPanelHeight = .default,
                                    @ViewBuilder content: @escaping () -> Content) -> some View {
        modifier(BottomPanelModifier(isPresented: isPresented, height: height, panelContent: content))
    }

}

#Preview {
    @Previewable @State var isPresented = true
    Button("Show panel") { isPresented = true }
        .bottomPanel(isPresented: $isPresented, height: .automatic) {
            VStack(spacing: 16) {
                Text("Upgrade to Pro").textStyle(.headline2)
                CTAButton("Yearly – save 20%", style: .upsell) { isPresented = false }
                CTAButton("Monthly", priority: .secondary) { isPresented = false }
            }
            .padding(24)
        }
}
