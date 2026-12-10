//
//  BulletView.swift
//
//
//  Created by Navneet Verma on 11/12/20.
//

import SwiftUI

/// One line in a `BulletView`.
public protocol BulletItem {
    var title: String { get }
    var bulletIcon: Image? { get }
}

/// A title followed by icon bullets and an optional ambient button.
public struct BulletView: View {

    let title: String
    let bullets: [any BulletItem]
    let buttonTitle: String?
    let buttonAction: (() -> Void)?

    public init(title: String, bullets: [any BulletItem], buttonTitle: String? = nil, buttonAction: (() -> Void)? = nil) {
        self.title = title
        self.bullets = bullets
        self.buttonTitle = buttonTitle
        self.buttonAction = buttonAction
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .textStyle(.title2)
                .fixedSize(horizontal: false, vertical: true)
            ForEach(bullets.indices, id: \.self) { index in
                IconText(bullets[index].title, style: .body4, icon: bullets[index].bulletIcon, iconTint: Color.SS.accent)
            }
            if let buttonTitle, let buttonAction {
                AmbientButton(buttonTitle, action: buttonAction)
                    .padding(.top, 8)
            }
        }
    }

}

private struct PreviewBullet: BulletItem {
    let title: String
    let bulletIcon: Image? = Image(systemName: "checkmark.circle")
}

#Preview {
    BulletView(title: "What you'll need",
               bullets: [PreviewBullet(title: "Your email address"), PreviewBullet(title: "About 2 minutes")],
               buttonTitle: "Get started") {}
        .padding()
}
