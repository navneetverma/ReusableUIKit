//
//  FullScreenModal.swift
//
//
//  Created by Navneet Verma on 12/9/26.
//

import SwiftUI

extension View {

    /// Presents `content` over the entire screen, including navigation and tab bars, no matter how
    /// large the view this is attached to is. The cover has a clear background and fades in instead
    /// of sliding up, so `content` supplies its own backdrop.
    func fullScreenModal<Content: View>(isPresented: Binding<Bool>, @ViewBuilder content: @escaping () -> Content) -> some View {
        fullScreenCover(isPresented: isPresented) {
            FadeInContainer(content: content)
                .presentationBackground(.clear)
        }
        // Suppress the default slide-up transition of the cover; the content fades in instead.
        .transaction(value: isPresented.wrappedValue) { $0.disablesAnimations = true }
    }

}

/// Fades its content in when it first appears.
private struct FadeInContainer<Content: View>: View {

    let content: () -> Content

    @State private var isVisible = false

    var body: some View {
        content()
            .opacity(isVisible ? 1 : 0)
            .onAppear {
                withAnimation(.easeOut(duration: 0.2)) { isVisible = true }
            }
    }

}
