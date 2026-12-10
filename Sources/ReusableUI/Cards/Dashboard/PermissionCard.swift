//
//  PermissionCard.swift
//
//
//  Created by Navneet Verma on 2/24/21.
//

import SwiftUI

/// A card showing whether a permission is on or off, with a button to turn it on.
public struct PermissionCard: View {

    let icon: Image
    let message: String
    let isEnabled: Bool
    let buttonTitle: String
    let action: () -> Void
    let enabledColor: Color
    let disabledColor: Color

    public init(icon: Image,
                body: String,
                isEnabled: Bool,
                buttonTitle: String,
                enabledColor: Color = Color.SS.accent,
                disabledColor: Color = Color.SS.Grey.light,
                action: @escaping () -> Void) {
        self.icon = icon
        self.message = body
        self.isEnabled = isEnabled
        self.buttonTitle = buttonTitle
        self.enabledColor = enabledColor
        self.disabledColor = disabledColor
        self.action = action
    }

    private var tint: Color {
        isEnabled ? enabledColor : disabledColor
    }

    private var stateText: String {
        (isEnabled ? "on" : "off").localized
    }

    public var body: some View {
        VStack(spacing: 8) {
            icon
                .renderingMode(.template)
                .foregroundStyle(tint)
            Text(stateText)
                .textStyle(TextStyle.body2.colored(tint))
            Text(message)
                .textStyle(.body1)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            // Keep the button's space so the card height doesn't change when the permission turns on.
            AmbientButton(buttonTitle, action: action)
                .opacity(isEnabled ? 0 : 1)
                .disabled(isEnabled)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 30)
        .padding(.vertical, 22)
        .background(RoundedRectangle(cornerRadius: 5).fill(Color.SS.Grey.cool))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(message))
        .accessibilityValue(Text(stateText))
        .accessibilityHint(isEnabled ? Text("") : Text(buttonTitle))
        .accessibilityAddTraits(isEnabled ? [] : .isButton)
        .accessibilityAction {
            if !isEnabled { action() }
        }
    }

}

#Preview {
    VStack(spacing: 16) {
        PermissionCard(icon: Image(systemName: "bell"), body: "Get notified when someone replies to you.", isEnabled: false, buttonTitle: "Turn on") {}
        PermissionCard(icon: Image(systemName: "location"), body: "Show results near your current location.", isEnabled: true, buttonTitle: "Turn on") {}
    }
    .padding()
}
