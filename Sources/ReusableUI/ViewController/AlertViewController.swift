//
//  AlertViewController.swift
//
//
//  Created by Navneet Verma on 11/19/20.
//  Copyright © 2020 NVUIKit. All rights reserved.
//

import SwiftUI

/// A design-system alert: an optional colored supertitle, title, message and image, followed by stacked actions.
public struct CustomAlert: View {

    public enum Style: Sendable {
        /// Centered vertically.
        case alert
        /// Pinned near the bottom of the screen.
        case actionSheet
    }

    public enum Message {
        case plain(String)
        case attributed(AttributedString)
    }

    let supertitle: String?
    let supertitleStyle: AlertStyle
    let title: String?
    let message: Message?
    let image: Image?
    let actions: [AlertAction]
    let dismiss: () -> Void

    public init(supertitle: String? = nil,
                supertitleStyle: AlertStyle = .info,
                title: String? = nil,
                message: Message? = nil,
                image: Image? = nil,
                actions: [AlertAction],
                dismiss: @escaping () -> Void) {
        self.supertitle = supertitle
        self.supertitleStyle = supertitleStyle
        self.title = title
        self.message = message
        self.image = image
        self.actions = actions
        self.dismiss = dismiss
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 0) {
                if let supertitle {
                    Text(supertitle)
                        .textStyle(TextStyle.label2.colored(supertitleStyle.color))
                        .padding(.bottom, 2)
                }
                if let title {
                    Text(title)
                        .textStyle(.headline1)
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityAddTraits(.isHeader)
                }
            }
            if let message {
                messageText(message)
                    .textStyle(.body1)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let image {
                image
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .clipped()
            }
            VStack(spacing: 10) {
                ForEach(actions) { action in
                    AlertActionButton(action: action) {
                        // Dismiss first, then run the handler, matching the UIKit behavior.
                        dismiss()
                        action.handler?()
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(25)
        .background(RoundedRectangle(cornerRadius: 3).fill(Color.SS.Grey.cool))
        .accessibilityElement(children: .contain)
        .accessibilityAddTraits(.isModal)
    }

    private func messageText(_ message: Message) -> Text {
        switch message {
        case let .plain(text): Text(text)
        case let .attributed(text): Text(text)
        }
    }

}

private struct CustomAlertModifier: ViewModifier {

    @Binding var isPresented: Bool
    let style: CustomAlert.Style
    let alert: () -> CustomAlert

    @Environment(\.scenePhase) private var scenePhase

    func body(content: Content) -> some View {
        content
            // Full-screen so the dimmed backdrop covers the whole screen, not just this view's bounds.
            .fullScreenModal(isPresented: $isPresented) {
                ZStack(alignment: style == .alert ? .center : .bottom) {
                    Color.black.opacity(0.5)
                        .ignoresSafeArea()
                        .accessibilityHidden(true)
                    alert()
                        .padding(.horizontal, 10)
                        .padding(.bottom, style == .actionSheet ? 40 : 0)
                }
            }
            // Dismiss when the app leaves the foreground.
            .onChange(of: scenePhase) { _, phase in
                if phase != .active {
                    isPresented = false
                }
            }
    }

}

public extension View {

    /// Presents a `CustomAlert` over this view with a dimmed background.
    func customAlert(isPresented: Binding<Bool>,
                     style: CustomAlert.Style = .alert,
                     supertitle: String? = nil,
                     supertitleStyle: AlertStyle = .info,
                     title: String? = nil,
                     message: CustomAlert.Message? = nil,
                     image: Image? = nil,
                     actions: [AlertAction]) -> some View {
        modifier(CustomAlertModifier(isPresented: isPresented, style: style) {
            CustomAlert(supertitle: supertitle,
                        supertitleStyle: supertitleStyle,
                        title: title,
                        message: message,
                        image: image,
                        actions: actions) {
                isPresented.wrappedValue = false
            }
        })
    }

}

#Preview {
    @Previewable @State var isPresented = true
    Button("Show alert") { isPresented = true }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .customAlert(isPresented: $isPresented,
                     supertitle: "Delete document",
                     supertitleStyle: .alert,
                     title: "Delete \"Q3 Report\"?",
                     message: .plain("It will be permanently removed from your library. This can't be undone."),
                     actions: [
                        AlertAction(title: "Delete", style: .destructive),
                        AlertAction(title: "Keep document", style: .cancel)
                     ])
}
