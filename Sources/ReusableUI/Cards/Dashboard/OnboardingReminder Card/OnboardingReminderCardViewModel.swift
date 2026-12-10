//
//  OnboardingReminderCardViewModel.swift
//
//
//  Created by Navneet Verma on 12/1/20.
//

import Observation
import SwiftUI

/// State for an `OnboardingReminderCard`.
///
/// The card starts in `titleOnly` or `titleAndBody`. The secondary ("not now") button moves it to
/// `lastCall`, and the last-call button moves it to `finished`, at which point the card hides itself.
@MainActor
@Observable
open class OnboardingReminderCardViewModel {

    public enum ViewState: Int, Sendable {
        case lastCall
        case titleOnly
        case titleAndBody
        case finished
    }

    public private(set) var viewState: ViewState

    public var title: String
    public var subtitle: String? {
        didSet { display() }
    }
    public var leadingImage: Image?
    public var primaryButtonText: String
    public var primaryButtonAction: (() -> Void)?
    public var secondaryButtonText: String?
    public var lastCallBody: String?
    public var lastCallButtonText: String?
    /// Called whenever `viewState` changes.
    public var onViewStateChange: ((ViewState) -> Void)?

    public init(title: String,
                subtitle: String? = nil,
                leadingImage: Image? = nil,
                primaryButtonText: String,
                primaryButtonAction: (() -> Void)?,
                secondaryButtonText: String? = nil,
                lastCallBody: String? = nil,
                lastCallButtonText: String? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.leadingImage = leadingImage
        self.primaryButtonText = primaryButtonText
        self.primaryButtonAction = primaryButtonAction
        self.secondaryButtonText = secondaryButtonText
        self.lastCallBody = lastCallBody
        self.lastCallButtonText = lastCallButtonText
        self.viewState = subtitle == nil ? .titleOnly : .titleAndBody
    }

    // MARK: - Actions

    public func tappedPrimaryAction() {
        primaryButtonAction?()
    }

    public func displayLastCall() {
        setViewState(.lastCall)
    }

    public func finish() {
        setViewState(.finished)
    }

    /// Re-evaluates the title/body state unless the card is already in last call or finished.
    public func display() {
        guard viewState != .lastCall, viewState != .finished else { return }
        setViewState(subtitle == nil ? .titleOnly : .titleAndBody)
    }

    /// Override point for subclasses; called after every state change.
    open func viewStateUpdated(_ state: ViewState) {}

    private func setViewState(_ state: ViewState) {
        viewState = state
        viewStateUpdated(state)
        onViewStateChange?(state)
    }

}
