//
//  RowSubview.swift
//
//
//  Created by Navneet Verma on 1/22/21.
//

import SwiftUI

/// Extra content shown below a row's main line.
public enum RowSubview {
    /// An optional image, subtitle and warning, stacked vertically.
    case customRowStack(image: Image? = nil, subtitle: String? = nil, warning: String? = nil)
    /// Any custom content.
    case custom(AnyView)

    public static func custom<Content: View>(@ViewBuilder _ content: () -> Content) -> RowSubview {
        .custom(AnyView(content()))
    }
}

struct RowSubviewContent: View {

    let subview: RowSubview

    var body: some View {
        switch subview {
        case let .customRowStack(image, subtitle, warning):
            VStack(alignment: .leading, spacing: 10) {
                if let image {
                    image
                        .resizable()
                        .scaledToFit()
                        .padding(.top, 6)
                }
                if let subtitle {
                    Text(subtitle)
                        .textStyle(.body4)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if let warning {
                    IconText(warning, style: .message1, icon: Image("WarningIcon", bundle: .module))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        case let .custom(view):
            view
        }
    }

}
