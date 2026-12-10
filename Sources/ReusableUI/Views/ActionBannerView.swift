//
//  ActionBannerView.swift
//
//
//  Created by Navneet Verma on 11/5/20.
//

import SwiftUI

/// Severity used by banners and alerts.
public enum AlertStyle: Sendable {
    case info
    case warning
    case alert

    public var color: Color {
        switch self {
        case .info: Color.SS.accent
        case .warning: Color.SS.Yellow.base
        case .alert: Color.SS.Red.base
        }
    }

    /// Text and icon color drawn on top of `color`. Amber needs dark text to stay readable.
    public var contentColor: Color {
        self == .warning ? Color.SS.Grey.dark : Color.SS.Grey.white
    }
}

/// A full-width colored banner with a message and an underlined action.
public struct ActionBannerView: View {

    let style: AlertStyle
    let message: String
    let actionTitle: String?
    let action: (() -> Void)?

    public init(style: AlertStyle = .info, body: String, actionTitle: String? = nil, action: (() -> Void)? = nil) {
        self.style = style
        self.message = body
        self.actionTitle = actionTitle
        self.action = action
    }

    public var body: some View {
        HStack(spacing: 8) {
            Text(message)
                .textStyle(TextStyle.body3.colored(style.contentColor))
                .frame(maxWidth: .infinity, alignment: .leading)
                .fixedSize(horizontal: false, vertical: true)
            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .buttonStyle(.plain)
                    .textStyle(TextStyle.link2.colored(style.contentColor))
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 24)
        .frame(maxWidth: .infinity)
        .background(style.color)
    }

}

#Preview {
    VStack(spacing: 0) {
        ActionBannerView(style: .info, body: "A new version is available.", actionTitle: "Update") {}
        ActionBannerView(style: .warning, body: "Your storage is almost full.", actionTitle: "Manage") {}
        ActionBannerView(style: .alert, body: "No internet connection.")
    }
}
