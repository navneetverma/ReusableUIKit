//
//  ComponentTests.swift
//
//
//  Created by Navneet Verma on 12/9/26.
//

import SwiftUI
import Testing
import UIKit
@testable import ReusableUI

private enum Theme: String, CaseIterable, Hashable, RadioOptionConvertible {
    case light, dark, system
    var title: String { rawValue }
    var description: String? { nil }
}

private enum Category: String, CaseIterable, Hashable, CustomStringConvertible {
    case work, personal
    var description: String { rawValue }
}

@MainActor
struct ComponentTests {

    // MARK: StepTimerControl

    @Test func timerIncrementSnapsToStepAndClamps() {
        let range: ClosedRange<TimeInterval> = 30...300
        #expect(StepTimerControl.incremented(90, step: 30, range: range) == 120)
        #expect(StepTimerControl.incremented(75, step: 30, range: range) == 90)
        #expect(StepTimerControl.incremented(290, step: 30, range: range) == 300)
    }

    @Test func timerDecrementSnapsToStepAndClamps() {
        let range: ClosedRange<TimeInterval> = 30...300
        #expect(StepTimerControl.decremented(90, step: 30, range: range) == 60)
        #expect(StepTimerControl.decremented(75, step: 30, range: range) == 60)
        #expect(StepTimerControl.decremented(40, step: 30, range: range) == 30)
    }

    // MARK: CyclingPillLabel

    @Test func pillIndexWrapsOnlyWhenCycling() {
        #expect(CyclingPillLabel.nextIndex(after: 2, count: 3, cycles: true) == 0)
        #expect(CyclingPillLabel.nextIndex(after: 2, count: 3, cycles: false) == 2)
        #expect(CyclingPillLabel.previousIndex(before: 0, count: 3, cycles: true) == 2)
        #expect(CyclingPillLabel.previousIndex(before: 0, count: 3, cycles: false) == 0)
        #expect(CyclingPillLabel.nextIndex(after: 0, count: 0, cycles: true) == 0)
    }

    // MARK: TextInputRow

    @Test func textInputLimitTruncates() {
        #expect(TextInputRow.limited("Jane Appleseed", to: 10) == "Jane Apple")
        #expect(TextInputRow.limited("Short", to: 10) == "Short")
        #expect(TextInputRow.limited("No limit at all", to: nil) == "No limit at all")
    }

    // MARK: Section bindings

    @Test func radioSectionSelectsOnlyOneOption() throws {
        var mode = Theme.light
        let binding = Binding(get: { mode }, set: { mode = $0 })
        let section = ListSection.radio(selection: binding)
        #expect(section.rows.count == Theme.allCases.count)

        let darkRow = try #require(section.rows.first { $0.id == AnyHashable(Theme.dark) })
        guard case let .radioButton(_, _, isOn) = darkRow.kind else {
            Issue.record("Expected a radio button row")
            return
        }
        #expect(isOn.wrappedValue == false)
        isOn.wrappedValue = true
        #expect(mode == .dark)
        // Turning a selected radio off leaves the selection unchanged.
        isOn.wrappedValue = false
        #expect(mode == .dark)
    }

    @Test func checkboxSectionTogglesMembership() throws {
        var selected: Set<Theme> = [.light]
        let binding = Binding(get: { selected }, set: { selected = $0 })
        let section = ListSection.checkbox(selection: binding)

        let systemRow = try #require(section.rows.first { $0.id == AnyHashable(Theme.system) })
        guard case let .checkboxButton(_, _, isOn) = systemRow.kind else {
            Issue.record("Expected a checkbox row")
            return
        }
        isOn.wrappedValue = true
        #expect(selected == [.light, .system])
        isOn.wrappedValue = false
        #expect(selected == [.light])
    }

    @Test func singleSelectChecklistReplacesSelection() throws {
        var selected: Set<Category> = [.work]
        let binding = Binding(get: { selected }, set: { selected = $0 })
        let section = ListSection.checklist(selection: binding, allowsMultipleSelection: false)

        let personalRow = try #require(section.rows.first { $0.id == AnyHashable(Category.personal) })
        guard case let .checkmark(_, isOn) = personalRow.kind else {
            Issue.record("Expected a checkmark row")
            return
        }
        isOn.wrappedValue = true
        #expect(selected == [.personal])
        isOn.wrappedValue = false
        #expect(selected.isEmpty)
    }

    // MARK: OnboardingReminderCardViewModel

    @Test func reminderMovesThroughLastCallToFinished() {
        let viewModel = OnboardingReminderCardViewModel(title: "Complete your profile", subtitle: "Add a photo", primaryButtonText: "Continue", primaryButtonAction: nil)
        #expect(viewModel.viewState == .titleAndBody)
        viewModel.subtitle = nil
        #expect(viewModel.viewState == .titleOnly)
        viewModel.displayLastCall()
        #expect(viewModel.viewState == .lastCall)
        // display() doesn't leave last call.
        viewModel.display()
        #expect(viewModel.viewState == .lastCall)
        viewModel.finish()
        #expect(viewModel.viewState == .finished)
    }

}
