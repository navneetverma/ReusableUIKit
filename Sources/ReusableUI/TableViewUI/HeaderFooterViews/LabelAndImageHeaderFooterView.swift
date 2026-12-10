//
//  LabelAndImageHeaderFooterView.swift
//
//
//  Created by Navneet Verma on 2/18/21.
//

import SwiftUI

/// A section header or footer with a small icon followed by a title.
public struct LabelAndImageHeaderFooterView: View {

    let title: String
    let image: Image

    public init(title: String, image: Image) {
        self.title = title
        self.image = image
    }

    public var body: some View {
        HStack(spacing: 8) {
            image
                .resizable()
                .scaledToFit()
                .frame(width: 14, height: 14)
            Text(title)
                .textStyle(.title2)
                .textCase(nil)
        }
        .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
    }

}
