//
//  OnboardingReminderCard.swift
//
//
//  Created by Navneet Verma on 12/1/20.
//

import SwiftUI

/// A dashboard card reminding the user to finish onboarding, with a primary action, a "not now"
/// action, and a follow-up "last call" message. The card disappears once finished.
public struct OnboardingReminderCard: View {

    let viewModel: OnboardingReminderCardViewModel

    public init(viewModel: OnboardingReminderCardViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        Group {
            if viewModel.viewState != .finished {
                content
                    .padding(.vertical, 24)
                    .padding(.horizontal, 25)
                    .frame(maxWidth: 325, minHeight: 90, alignment: .leading)
                    .dashboardCard()
                    .transition(.opacity.combined(with: .scale(scale: 0.95)))
            }
        }
        .animation(.easeInOut, value: viewModel.viewState)
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.viewState {
        case .titleOnly, .titleAndBody:
            HStack(alignment: .top, spacing: 20) {
                viewModel.leadingImage?
                    .resizable()
                    .scaledToFit()
                    .frame(width: 28, height: 28)
                VStack(alignment: .leading, spacing: 5) {
                    Text(viewModel.title)
                        .textStyle(viewModel.viewState == .titleOnly ? TextStyle.title2.weighted(.medium) : .title2)
                        .fixedSize(horizontal: false, vertical: true)
                    if viewModel.viewState == .titleAndBody, let subtitle = viewModel.subtitle {
                        Text(subtitle)
                            .textStyle(.body4)
                            .lineLimit(3)
                    }
                    HStack(spacing: 25) {
                        AmbientButton(viewModel.primaryButtonText) {
                            viewModel.tappedPrimaryAction()
                        }
                        if let secondaryButtonText = viewModel.secondaryButtonText {
                            AmbientButton(secondaryButtonText, style: .dismiss) {
                                viewModel.displayLastCall()
                            }
                        }
                    }
                }
            }
        case .lastCall:
            VStack(alignment: .leading, spacing: 5) {
                if let lastCallBody = viewModel.lastCallBody {
                    Text(lastCallBody)
                        .font(.callout)
                        .foregroundStyle(Color.SS.Grey.medium)
                        .fixedSize(horizontal: false, vertical: true)
                }
                AmbientButton(viewModel.lastCallButtonText ?? "OK", style: .dismiss) {
                    viewModel.finish()
                }
            }
        case .finished:
            EmptyView()
        }
    }

}

#Preview {
    @Previewable @State var viewModel = OnboardingReminderCardViewModel(
        title: "Complete your profile",
        subtitle: "Add a photo and a short bio so people know it's you.",
        leadingImage: Image(systemName: "person.crop.circle.badge.plus"),
        primaryButtonText: "Continue",
        primaryButtonAction: nil,
        secondaryButtonText: "Not now",
        lastCallBody: "You can finish your profile any time from Settings.",
        lastCallButtonText: "Got it")
    OnboardingReminderCard(viewModel: viewModel)
        .padding()
}
