//
//  Tooltip.swift
//
//
//  Created by Navneet Verma on 12/15/20.
//

import SwiftUI

/// A blue callout with a downward-pointing arrow.
public struct Tooltip: View {

    let title: String

    public init(title: String) {
        self.title = title
    }

    public var body: some View {
        Text(title)
            .textStyle(TextStyle.label1.colored(Color.SS.Grey.cool))
            .multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true)
            .padding(.vertical, 8)
            .padding(.horizontal, 13)
            .frame(maxWidth: 250)
            .background(RoundedRectangle(cornerRadius: 4).fill(Color.SS.accent))
            .padding(.bottom, 7)
            .background(alignment: .bottom) {
                TooltipArrow()
                    .fill(Color.SS.accent)
                    .frame(width: 12, height: 7)
            }
            .opacity(0.9)
    }

}

/// A downward-pointing triangle.
struct TooltipArrow: Shape {

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.closeSubpath()
        return path
    }

}

private struct TooltipModifier: ViewModifier {

    @Binding var isPresented: Bool
    let title: String
    let duration: TimeInterval?

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if isPresented {
                    Tooltip(title: title)
                        .fixedSize()
                        .alignmentGuide(.top) { $0[.bottom] }
                        .transition(.opacity)
                        .allowsHitTesting(false)
                        .task {
                            AccessibilityNotification.Announcement(title).post()
                            guard let duration else { return }
                            try? await Task.sleep(for: .seconds(duration))
                            guard !Task.isCancelled else { return }
                            isPresented = false
                        }
                }
            }
            .animation(.easeInOut(duration: 0.3), value: isPresented)
    }

}

public extension View {

    /// Shows a tooltip centered above this view. It hides after `duration` seconds, or stays until
    /// `isPresented` is set to false when `duration` is `nil`.
    func tooltip(isPresented: Binding<Bool>, title: String, duration: TimeInterval? = 2) -> some View {
        modifier(TooltipModifier(isPresented: isPresented, title: title, duration: duration))
    }

}

#Preview {
    @Previewable @State var isPresented = true
    Button("Show me a tip") { isPresented = true }
        .buttonStyle(.cta)
        .tooltip(isPresented: $isPresented, title: "Tip: swipe left on any document to archive it.", duration: nil)
        .padding(.top, 100)
}
