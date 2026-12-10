//
//  CyclingImageView.swift
//
//
//  Created by Navneet Verma on 11/19/20.
//

import SwiftUI

/// Shows one image at a time from a list of local or remote images; tapping advances to the next one.
/// A finger icon hints that the image is tappable when there's more than one.
public struct CyclingImageView: View {

    public enum ImageReference: Hashable, Sendable {
        case local(name: String, bundle: Bundle? = nil)
        case remote(URL)
    }

    let images: [ImageReference]
    @Binding var index: Int

    public init(images: [ImageReference], index: Binding<Int>) {
        self.images = images
        self._index = index
    }

    public var body: some View {
        ZStack {
            Color.SS.Grey.white
            if images.indices.contains(index) {
                imageView(images[index])
                    .id(images[index])
                    .transition(.opacity)
            }
        }
        .clipped()
        .overlay(alignment: .bottomTrailing) {
            if images.count > 1 {
                Image("FingerIcon", bundle: .module)
                    .padding(.trailing, 24)
                    .padding(.bottom, 16)
                    .accessibilityHidden(true)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            guard !images.isEmpty else { return }
            withAnimation { index = (index + 1) % images.count }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityAddTraits(images.count > 1 ? .isButton : .isImage)
        .accessibilityValue(Text("\(index + 1) of \(images.count)"))
    }

    @ViewBuilder
    private func imageView(_ reference: ImageReference) -> some View {
        switch reference {
        case let .local(name, bundle):
            Image(name, bundle: bundle)
                .resizable()
                .scaledToFill()
        case let .remote(url):
            AsyncImage(url: url) { phase in
                switch phase {
                case let .success(image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    Color.clear
                case .empty:
                    ProgressView()
                        .controlSize(.large)
                        .tint(Color.SS.accent)
                @unknown default:
                    Color.clear
                }
            }
        }
    }

}

#Preview {
    @Previewable @State var index = 0
    CyclingImageView(images: [.local(name: "MilestoneCompleteIcon", bundle: .module), .local(name: "WarningIcon", bundle: .module)], index: $index)
        .frame(height: 200)
}
