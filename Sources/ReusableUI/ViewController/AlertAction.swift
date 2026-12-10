//
//  AlertAction.swift
//
//
//  Created by Navneet Verma on 11/19/20.
//  Copyright © 2020 NVUIKit. All rights reserved.
//

import SwiftUI

/// A button shown in a `CustomAlert`.
public struct AlertAction: Identifiable {

    public enum Style: Sendable {
        case `default`
        case cancel
        case destructive
    }

    public let id = UUID()
    public var title: String
    public var style: Style
    public var isEnabled: Bool
    public var handler: (() -> Void)?

    public init(title: String, style: Style = .default, isEnabled: Bool = true, handler: (() -> Void)? = nil) {
        self.title = title
        self.style = style
        self.isEnabled = isEnabled
        self.handler = handler
    }

}

/// Renders an `AlertAction` as a design-system CTA button.
struct AlertActionButton: View {

    let action: AlertAction
    let perform: () -> Void

    var body: some View {
        Button(action.title, role: role, action: perform)
            .buttonStyle(buttonStyle)
            .frame(maxWidth: .infinity)
            .disabled(!action.isEnabled)
    }

    private var role: ButtonRole? {
        switch action.style {
        case .default: nil
        case .cancel: .cancel
        case .destructive: .destructive
        }
    }

    private var buttonStyle: CTAButtonStyle {
        switch action.style {
        case .default: .cta(.primary, style: .default)
        case .destructive: .cta(.primary, style: .alert)
        case .cancel: .cta(.tertiary)
        }
    }

}
