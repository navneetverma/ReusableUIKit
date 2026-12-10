//
//  ToastViewController.swift
//
//
//  Created by Navneet Verma on 12/15/20.
//

import SwiftUI

/// A small white card with an optional icon and a message.
public struct Toast: View {

    let title: String
    let icon: Image?

    public init(title: String, icon: Image? = nil) {
        self.title = title
        self.icon = icon
    }

    public var body: some View {
        HStack(spacing: 16) {
            icon
            Text(title)
                .textStyle(.body2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 4)
        .frame(maxWidth: .infinity, minHeight: 50)
        .background(
            RoundedRectangle(cornerRadius: 5)
                .fill(Color.SS.Grey.white)
                .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
        )
        .accessibilityElement(children: .combine)
    }

}

private struct ToastModifier: ViewModifier {

    @Binding var isPresented: Bool
    let title: String
    let icon: Image?
    let duration: TimeInterval

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) {
                if isPresented {
                    Toast(title: title, icon: icon)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                        .task {
                            AccessibilityNotification.Announcement(title).post()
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

    /// Shows a toast at the bottom of this view, announces it to VoiceOver, and hides it after `duration` seconds.
    func toast(isPresented: Binding<Bool>, title: String, icon: Image? = nil, duration: TimeInterval = 2) -> some View {
        modifier(ToastModifier(isPresented: isPresented, title: title, icon: icon, duration: duration))
    }

}

#Preview {
    @Previewable @State var isPresented = true
    Button("Show toast") { isPresented = true }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .toast(isPresented: $isPresented, title: "Your changes have been saved", icon: Image(systemName: "checkmark.circle.fill"))
}
