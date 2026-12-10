//
//  ActivityOverlay.swift
//
//
//  Created by Navneet Verma on 11/19/20.
//

import SwiftUI

/// A dimmed full-screen spinner with messages that advance every `messageInterval` seconds.
public struct ActivityOverlay: View {

    let messages: [String]
    let messageInterval: TimeInterval

    @State private var index = 0

    public init(messages: [String], messageInterval: TimeInterval = 5) {
        self.messages = messages
        self.messageInterval = messageInterval
    }

    public var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()
            VStack(spacing: 16) {
                ProgressView()
                    .controlSize(.large)
                    .tint(.white)
                if !messages.isEmpty {
                    CyclingPillLabel(values: messages,
                                     index: index,
                                     style: TextStyle.title2.colored(Color.SS.Grey.white),
                                     backgroundColor: Color.SS.accent)
                }
            }
            .padding(24)
        }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.updatesFrequently)
        .task(id: messages) {
            index = 0
            // Advance through the messages once, stopping on the last one.
            while index < messages.count - 1 {
                try? await Task.sleep(for: .seconds(messageInterval))
                guard !Task.isCancelled else { return }
                index = CyclingPillLabel.nextIndex(after: index, count: messages.count, cycles: false)
            }
        }
    }

}

public extension View {

    /// Covers the whole screen with an `ActivityOverlay` while `isPresented` is true.
    func activityOverlay(isPresented: Bool, messages: [String] = [], messageInterval: TimeInterval = 5) -> some View {
        // The overlay is driven by the caller's state, so the binding ignores writes from the system.
        fullScreenModal(isPresented: Binding(get: { isPresented }, set: { _ in })) {
            ActivityOverlay(messages: messages, messageInterval: messageInterval)
        }
    }

}

#Preview {
    Text("Content behind the overlay")
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .activityOverlay(isPresented: true, messages: ["Loading…", "Syncing your data…", "Almost done…"], messageInterval: 2)
}
