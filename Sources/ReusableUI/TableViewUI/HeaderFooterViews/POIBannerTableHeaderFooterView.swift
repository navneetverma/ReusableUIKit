//
//  POIBannerTableHeaderFooterView.swift
//
//
//  Created by Navneet Verma on 11/5/20.
//

import SwiftUI

/// A full-width banner used as a section header or footer. The button title is uppercased.
public struct POIBannerHeaderFooterView: View {

    let text: String
    let style: AlertStyle
    let buttonTitle: String?
    let action: (() -> Void)?

    public init(text: String, style: AlertStyle, buttonTitle: String? = nil, action: (() -> Void)? = nil) {
        self.text = text
        self.style = style
        self.buttonTitle = buttonTitle
        self.action = action
    }

    public var body: some View {
        ActionBannerView(style: style, body: text, actionTitle: buttonTitle?.uppercased(), action: action)
            .textCase(nil)
    }

}
