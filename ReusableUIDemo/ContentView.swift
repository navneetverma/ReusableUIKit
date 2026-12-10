//
//  ContentView.swift
//  ReusableUIDemo
//
//  Created by Navneet Verma on 12/6/26.
//

import ReusableUI
import SwiftUI

/// A catalog of every ReusableUI component, grouped by category.
struct ContentView: View {

    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Text Styles & Colors") { FoundationDemo() }
                NavigationLink("Buttons") { ButtonsDemo() }
                NavigationLink("Controls") { ControlsDemo() }
                NavigationLink("Views") { ViewsDemo() }
                NavigationLink("Cards") { CardsDemo() }
                NavigationLink("Presentations") { PresentationsDemo() }
                NavigationLink("Declarative List") { ListDemo() }
                NavigationLink("Grid") { GridDemo() }
            }
            .navigationTitle("ReusableUI")
        }
    }

}

// MARK: - Foundation

private struct FoundationDemo: View {

    private let styles: [(String, TextStyle)] = [
        ("headline1", .headline1), ("headline2", .headline2), ("title1", .title1), ("title2", .title2),
        ("title3", .title3), ("title4", .title4), ("body1", .body1), ("body2", .body2), ("body3", .body3),
        ("body4", .body4), ("label1", .label1), ("label2", .label2), ("label3", .label3), ("label4", .label4),
        ("message1", .message1), ("message2", .message2), ("button1", .button1), ("link1", .link1), ("link2", .link2)
    ]

    private let colors: [(String, Color)] = [
        ("accent", Color.SS.accent), ("accentPressed", Color.SS.accentPressed), ("accentLight", Color.SS.accentLight),
        ("accentSoft", Color.SS.accentSoft), ("upsell", Color.SS.upsell), ("success", Color.SS.success),
        ("Yellow.base (warning)", Color.SS.Yellow.base), ("Red.base (danger)", Color.SS.Red.base),
        ("Grey.dark (text)", Color.SS.Grey.dark), ("Grey.medium (secondary)", Color.SS.Grey.medium),
        ("Grey.light (border)", Color.SS.Grey.light), ("Grey.basic (track)", Color.SS.Grey.basic),
        ("Grey.cool (background)", Color.SS.Grey.cool)
    ]

    var body: some View {
        List {
            Section("Text styles") {
                ForEach(styles, id: \.0) { name, style in
                    Text(name).textStyle(style)
                }
            }
            Section("Colors") {
                ForEach(colors, id: \.0) { name, color in
                    HStack {
                        RoundedRectangle(cornerRadius: 4).fill(color).frame(width: 32, height: 32)
                        Text(name).textStyle(.body3)
                    }
                }
            }
        }
        .navigationTitle("Text Styles & Colors")
    }

}

// MARK: - Buttons

private struct ButtonsDemo: View {

    @State private var isLoading = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("CTA").textStyle(.label2)
                CTAButton("Primary") {}
                CTAButton("Secondary", priority: .secondary) {}
                CTAButton("tertiary", priority: .tertiary) {}
                CTAButton("Alert", style: .alert) {}
                CTAButton("Upsell", image: Image(systemName: "star.fill"), style: .upsell) {}
                CTAButton("Tap to load", isLoading: isLoading) {
                    isLoading = true
                    Task {
                        try? await Task.sleep(for: .seconds(2))
                        isLoading = false
                    }
                }
                CTAButton("Enabled", disabledTitle: "Disabled") {}.disabled(true)

                Text("Pill & Ambient").textStyle(.label2)
                HStack {
                    PillButton("default") {}
                    PillButton("alert", style: .alert) {}
                    PillButton("upsell", image: Image(systemName: "bolt.fill"), style: .upsell) {}
                }
                HStack(spacing: 24) {
                    AmbientButton("Default") {}
                    AmbientButton("Dismiss", style: .dismiss) {}
                    AmbientButton("Disabled") {}.disabled(true)
                }

                Text("Links").textStyle(.label2)
                LinkButton("Learn more") {}
                LinkButton("Sign in", label: .init("Already have an account?")) {}
                LinkButton("Contact support", label: .init("Need help?", position: .stacked), size: .small) {}

                Text("Chips").textStyle(.label2)
                HStack {
                    Chip("Default")
                    Chip("Alert", style: .alert)
                    Chip("Upsell", style: .upsell)
                    Chip("Gray", style: .gray)
                    Chip("Yellow", style: .yellow)
                }
            }
            .padding()
        }
        .navigationTitle("Buttons")
    }

}

// MARK: - Controls

private enum Frequency: String, CaseIterable, Hashable, Sendable, RadioOptionConvertible, LocalizedStringConvertible {
    case daily, weekly, monthly
    var title: String { rawValue.capitalized }
    var description: String? { nil }
    var localizedDescription: String? { String(rawValue.prefix(1)).uppercased() }
}

private struct TextSizeOption: SliderOptionConvertible {
    let title: String
}

private enum Category: String, PickerMenuOption, CaseIterable {
    case work = "Work", personal = "Personal", shopping = "Shopping"
}

private struct ControlsDemo: View {

    @State private var remember = true
    @State private var radioSelection = Frequency.daily
    @State private var pillSelection: Frequency? = .weekly
    @State private var segment = 0
    @State private var choices: [Frequency] = [.daily]
    @State private var sensitivity = 1
    @State private var duration: TimeInterval = 90
    @State private var time = TimePickerView.Time(hour: 9, minute: 0)
    @State private var category: Category?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Toggle("Remember me", isOn: $remember).toggleStyle(.checkbox)
                ForEach(Frequency.allCases, id: \.self) { option in
                    Toggle(option.title, isOn: Binding(get: { radioSelection == option }, set: { if $0 { radioSelection = option } }))
                        .toggleStyle(.radio)
                }
                RadioGroupView(selection: $pillSelection)
                    .padding(.horizontal, -24)
                SegmentedControl(selection: $segment, titles: ["Day", "Week", "Month"])
                MultipleChoiceView(options: Frequency.allCases, selection: $choices)
                StepSlider(options: ["Small", "Medium", "Large"].map(TextSizeOption.init), selection: $sensitivity)
                StepTimerControl(value: $duration, in: 30...300, step: 30)
                    .frame(maxWidth: .infinity)
                PickerField("Category", options: Category.allCases, selection: $category, placeholder: "Choose a category")
                TimePickerView(selection: $time, minuteInterval: 15)
            }
            .padding()
        }
        .navigationTitle("Controls")
    }

}

// MARK: - Views

private struct Bullet: BulletItem {
    let title: String
    let bulletIcon: Image? = Image(systemName: "checkmark.circle")
}

private enum Field: Hashable {
    case email, password
}

private struct ViewsDemo: View {

    @State private var email = ""
    @State private var password = ""
    @State private var focus: Field?
    @State private var albumTitle = "Summer Trip"
    @State private var pillIndex = 0

    private let pillValues = ["Loading…", "Syncing your data…", "Almost done…"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                InputField("Email",
                           text: $email,
                           placeholder: "name@example.com",
                           validator: { $0.contains("@") ? nil : "Enter a valid email address." },
                           isFocused: focusBinding(.email),
                           submitLabel: .next) { focus = .password }
                InputField("Password", text: $password, isSecureEntry: true, characterLimit: 20, isFocused: focusBinding(.password)) {
                    focus = nil
                }
                EditableTitleView(title: $albumTitle, image: Image(systemName: "photo.stack"), statusImage: Image(systemName: "checkmark.seal.fill"))
                    .frame(maxWidth: .infinity)
                ActionBannerView(style: .warning, body: "Your storage is almost full.", actionTitle: "Manage") {}
                MilestoneBubbleView(title: "Account created", body: "You're signed in and ready to go", icon: Image(systemName: "person.crop.circle"), isCompleted: true)
                MilestoneBubbleView(title: "Profile", body: "Add a photo and a short bio", icon: Image(systemName: "person.text.rectangle"), isCompleted: false)
                StepRowView(labelStyle: .bullet, stepIndex: 1, items: [.text("Open **Settings**.")])
                StepRowView(labelStyle: .text, stepIndex: 2, items: [.text("Tap **Notifications** and turn on alerts.")])
                BulletView(title: "What you'll need", bullets: [Bullet(title: "Your email address"), Bullet(title: "About 2 minutes")], buttonTitle: "Get started") {}
                CyclingPillLabel(values: pillValues, index: pillIndex)
                    .onTapGesture { pillIndex = CyclingPillLabel.nextIndex(after: pillIndex, count: pillValues.count, cycles: true) }
                HStack(spacing: 24) {
                    RingImageView(image: Image(systemName: "bell"), badgeText: "3").frame(width: 72)
                    RingImageView(image: Image(systemName: "plus"), isDottedLine: true).frame(width: 72)
                }
            }
            .padding()
        }
        .navigationTitle("Views")
    }

    private func focusBinding(_ field: Field) -> Binding<Bool> {
        Binding(get: { focus == field }, set: { focus = $0 ? field : (focus == field ? nil : focus) })
    }

}

// MARK: - Cards

private struct Folder: Identifiable {
    let id = UUID()
    let name: String
}

private struct CardsDemo: View {

    @State private var isExpanded = false
    @State private var notificationsOn = false
    @State private var reminder = OnboardingReminderCardViewModel(
        title: "Complete your profile",
        subtitle: "Add a photo and a short bio so people know it's you.",
        leadingImage: Image(systemName: "person.crop.circle.badge.plus"),
        primaryButtonText: "Continue",
        primaryButtonAction: nil,
        secondaryButtonText: "Not now",
        lastCallBody: "You can finish your profile any time from Settings.",
        lastCallButtonText: "Got it")

    private let folders = ["Inbox", "Today", "Upcoming", "Projects", "Archive"].map(Folder.init)

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                OnboardingReminderCard(viewModel: reminder)
                EmptyStateCardView(title: "No photos yet", subtitle: "Photos you add will appear here.", leadingImage: Image(systemName: "photo.on.rectangle"), trailingImage: Image(systemName: "chevron.right"))
                EmptyStateCardView(title: "No events today", leadingImage: Image(systemName: "calendar"), cardStyle: .secondary)
                PermissionCard(icon: Image(systemName: "bell"), body: "Get notified when someone replies to you.", isEnabled: notificationsOn, buttonTitle: "Turn on") {
                    notificationsOn = true
                }
                TableViewCard(items: folders, collapsedCount: 3, isExpanded: $isExpanded) { folder in
                    Text(folder.name)
                        .textStyle(.title2)
                        .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                        .padding(.horizontal, 24)
                }
            }
            .padding()
        }
        .background(Color.SS.viewBackground)
        .navigationTitle("Cards")
    }

}

// MARK: - Presentations

private struct PresentationsDemo: View {

    @State private var showAlert = false
    @State private var showSheetAlert = false
    @State private var showToast = false
    @State private var showTooltip = false
    @State private var showPanel = false
    @State private var showActivity = false

    var body: some View {
        VStack(spacing: 16) {
            CTAButton("Delete document", image: Image(systemName: "trash"), style: .alert) { showAlert = true }
            CTAButton("Sort documents", image: Image(systemName: "arrow.up.arrow.down"), priority: .secondary) { showSheetAlert = true }
            CTAButton("Save changes", image: Image(systemName: "square.and.arrow.down"), priority: .secondary) { showToast = true }
            CTAButton("Show me a tip", image: Image(systemName: "lightbulb"), priority: .secondary) { showTooltip.toggle() }
                .tooltip(isPresented: $showTooltip, title: "Tip: swipe left on any document to archive it.")
            CTAButton("Upgrade to Pro", image: Image(systemName: "sparkles"), style: .upsell) { showPanel = true }
            CTAButton("Sync now", image: Image(systemName: "arrow.triangle.2.circlepath"), priority: .tertiary) {
                showActivity = true
                Task {
                    try? await Task.sleep(for: .seconds(6))
                    showActivity = false
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .navigationTitle("Presentations")
        .customAlert(isPresented: $showAlert,
                     supertitle: "Delete document",
                     supertitleStyle: .alert,
                     title: "Delete \"Q3 Report\"?",
                     message: .plain("It will be permanently removed from your library. This can't be undone."),
                     actions: [AlertAction(title: "Delete", style: .destructive), AlertAction(title: "Keep document", style: .cancel)])
        .customAlert(isPresented: $showSheetAlert,
                     style: .actionSheet,
                     title: "Sort documents by",
                     actions: [AlertAction(title: "Name"), AlertAction(title: "Date modified"), AlertAction(title: "Size"), AlertAction(title: "Cancel", style: .cancel)])
        .toast(isPresented: $showToast, title: "Your changes have been saved", icon: Image(systemName: "checkmark.circle.fill"))
        .bottomPanel(isPresented: $showPanel, height: .automatic) {
            VStack(spacing: 16) {
                Text("Upgrade to Pro").textStyle(.headline2)
                Text("Unlimited storage, offline access and priority support.")
                    .textStyle(.body1)
                    .multilineTextAlignment(.center)
                CTAButton("Yearly – save 20%", style: .upsell) { showPanel = false }
                CTAButton("Monthly", priority: .secondary) { showPanel = false }
                AmbientButton("Not now", style: .dismiss) { showPanel = false }
            }
            .padding(24)
        }
        .activityOverlay(isPresented: showActivity, messages: ["Connecting…", "Syncing your documents…", "Almost done…"], messageInterval: 2)
    }

}

// MARK: - Declarative list

private struct ListDemo: View {

    @State private var alerts = true
    @State private var name = "Work Phone"
    @State private var mode = Frequency.daily
    @State private var days: Set<Frequency> = [.weekly]
    @State private var delay: TimeInterval = 60
    @State private var sensitivity = 1

    var body: some View {
        DeclarativeList(sections: [
            ListSection(id: "general", header: .poiBanner("Your subscription expires in 3 days.", style: .warning, buttonTitle: "Renew", action: {}), rows: [
                .toggle(title: "Push notifications", state: { $0 ? "On" : "Off" }, isOn: $alerts),
                .inputField(title: "Name", text: $name, maxCharacters: 14),
                .detail(title: "Plan", detail: "Pro"),
                .creditCard(title: "Payment", detail: "•••• 4242", cardImage: Image(systemName: "creditcard")),
                .imageCell(title: "Storage", subtitle: "85% used", trailingImage: Image(systemName: "externaldrive"), tintColor: Color.SS.accent),
                .actionRequired(title: "Email", subtitle: "Not verified", actionRequired: true, accessory: .disclosureIndicator) {},
                .cell(title: "Sounds", accessory: .disclosureIndicator) {}
            ], footer: .text("You can change these preferences at any time.")),
            .radio(id: "mode", header: .text("Frequency"), selection: $mode),
            .checkbox(id: "days", header: .text("Reminders"), selection: $days),
            ListSection(id: "timing", header: .textWithImage("Timing", image: Image(systemName: "timer")), rows: [
                .timer(title: "Auto-lock", detail: "Lock the app after this much inactivity.", range: 30...240, step: 30, value: $delay),
                .slider(title: "Text size", options: ["Small", "Medium", "Large"].map(TextSizeOption.init), selection: $sensitivity),
                .urgentAction(text: "Verify your email to finish setting up your account.", actionTitle: "Verify") {}
            ])
        ])
        .navigationTitle("Declarative List")
    }

}

// MARK: - Grid

private struct GridDemo: View {

    var body: some View {
        DeclarativeGrid(sections: [
            GridSection(id: "library", cells: [
                GridCell(id: "photos") { BubbleView(title: "Photos", image: Image(systemName: "photo"), badgeText: "12") },
                GridCell(id: "music") { BubbleView(title: "Music", image: Image(systemName: "music.note")) },
                GridCell(id: "documents") { BubbleView(title: "Documents", image: Image(systemName: "doc")) },
                GridCell(id: "downloads") { BubbleView(title: "Downloads", image: Image(systemName: "arrow.down.circle"), badgeText: "2") },
                GridCell(id: "add", onSelect: {}) { BubbleView(title: "Add", image: Image(systemName: "plus"), isDottedLine: true) }
            ]) {
                Text("Library").textStyle(.headline2).frame(maxWidth: .infinity, alignment: .leading)
            }
        ], layout: GridLayout(columnCount: 3, cellHeight: 130, spacing: 16))
        .padding(.horizontal)
        .navigationTitle("Grid")
    }

}

#Preview {
    ContentView()
}
