//
//  HeaderFooter.swift
//
//
//  Created by Navneet Verma on 10/27/20.
//

import SwiftUI

/// Content for a list section header or footer.
public enum HeaderFooterConfiguration {
    /// Plain text in the list header color.
    case text(String)
    /// Text with a small centered icon.
    case textWithImage(String, image: Image)
    /// A full-width colored banner with an action.
    case poiBanner(String, style: AlertStyle, buttonTitle: String?, action: (() -> Void)?)
    /// Any custom content.
    case custom(AnyView)

    public static func custom<Content: View>(@ViewBuilder _ content: () -> Content) -> HeaderFooterConfiguration {
        .custom(AnyView(content()))
    }
}

struct HeaderFooterView: View {

    let configuration: HeaderFooterConfiguration
    let isFooter: Bool

    var body: some View {
        switch configuration {
        case let .text(text):
            Text(text)
                .textStyle(TextStyle.body3.colored(Color.SS.listHeader))
                .textCase(nil)
                .fixedSize(horizontal: false, vertical: true)
        case let .textWithImage(text, image):
            LabelAndImageHeaderFooterView(title: text, image: image)
        case let .poiBanner(text, style, buttonTitle, action):
            POIBannerHeaderFooterView(text: text, style: style, buttonTitle: buttonTitle, action: action)
        case let .custom(view):
            view
        }
    }

    /// Banners span the full width of the list.
    var isEdgeToEdge: Bool {
        if case .poiBanner = configuration { return true }
        return false
    }

}
