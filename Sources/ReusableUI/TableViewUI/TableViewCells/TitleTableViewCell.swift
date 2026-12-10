//
//  TitleTableViewCell.swift
//
//
//  Created by Navneet Verma on 10/27/20.
//

import SwiftUI

/// A single-line title.
struct TitleRow: View {

    let title: String
    var accessory: RowAccessory = .none

    var body: some View {
        HStack {
            Text(title)
                .textStyle(.title2)
                .frame(maxWidth: .infinity, alignment: .leading)
            RowAccessoryView(accessory: accessory)
        }
        .padding(.vertical, 18)
    }

}

/// A title above a multi-line detail.
struct SubtitleRow: View {

    let title: String
    let detail: String
    let accessory: RowAccessory

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .textStyle(.title2)
                Text(detail)
                    .textStyle(.body4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            RowAccessoryView(accessory: accessory)
        }
        .padding(.vertical, 16)
    }

}

/// A title (and optional subtitle) with right-aligned detail text, optionally preceded by an image
/// such as a card brand logo.
struct DetailRow: View {

    let title: String
    let subtitle: String?
    let detail: String
    let detailImage: Image?
    let accessory: RowAccessory

    var body: some View {
        HStack(spacing: 8) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .textStyle(.title2)
                if let subtitle {
                    Text(subtitle)
                        .textStyle(.body4)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .layoutPriority(1)
            Spacer(minLength: 0)
            HStack(spacing: 6) {
                detailImage?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 38, height: 24)
                Text(detail)
                    .textStyle(.body1)
                    .multilineTextAlignment(.trailing)
            }
            RowAccessoryView(accessory: accessory)
        }
        .padding(.vertical, 16)
        .accessibilityElement(children: .combine)
    }

}

/// A leading image, title and trailing image, with an optional subtitle under the title.
struct ImageRow: View {

    let title: String
    let subtitle: String?
    let accessory: RowAccessory
    let leadingImage: Image?
    let trailingImage: Image?
    let tintColor: Color?

    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            if let leadingImage {
                tinted(leadingImage)
                    .frame(width: 32, height: 32)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .textStyle(.title2)
                if let subtitle {
                    Text(subtitle)
                        .textStyle(.message2)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let trailingImage {
                tinted(trailingImage)
                    .frame(width: 24, height: 24)
            }
            RowAccessoryView(accessory: accessory)
        }
        .padding(.vertical, 14)
    }

    private func tinted(_ image: Image) -> some View {
        image
            .renderingMode(tintColor == nil ? .original : .template)
            .resizable()
            .scaledToFit()
            .foregroundStyle(tintColor ?? Color.SS.defaultText)
    }

}

/// A title and a red subtitle, with an error icon when action is required.
struct ActionRequiredRow: View {

    let title: String
    let subtitle: String
    let actionRequired: Bool
    let accessory: RowAccessory

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .textStyle(.title2)
                HStack(spacing: 6) {
                    if actionRequired {
                        Image("ErrorIcon", bundle: .module)
                            .accessibilityLabel(Text("Action required"))
                    }
                    Text(subtitle)
                        .textStyle(TextStyle.message2.colored(Color.SS.Red.base))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            RowAccessoryView(accessory: accessory)
        }
        .padding(.vertical, 16)
    }

}

/// Multi-line text above a link-styled label. The whole row is the tap target.
struct TextWithButtonRow: View {

    let text: String
    let buttonTitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(text)
                .textStyle(.body1)
                .fixedSize(horizontal: false, vertical: true)
            Text(buttonTitle)
                .textStyle(.link1)
                .accessibilityAddTraits(.isButton)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 16)
    }

}
