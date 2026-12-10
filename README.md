# ReusableUI

A SwiftUI component library with a shared design system: text styles, colors, a bundled typeface (DIN Next LT Pro), buttons, form controls, cards, presentations, and declarative list and grid builders.

- **Platform:** iOS 17+
- **Swift:** 6.0 (Swift Package Manager)
- **License:** MIT

The `ReusableUIDemo` app in this repository shows every component. Open `ReusableUI.xcodeproj` and run the `ReusableUIDemo` scheme, or read `ReusableUIDemo/ContentView.swift` for working examples.

## Contents

- [Installation](#installation)
- [Setup](#setup)
- [Foundation](#foundation)
  - [Text styles](#text-styles)
  - [Colors](#colors)
  - [Fonts](#fonts)
- [Buttons](#buttons)
  - [CTAButton](#ctabutton)
  - [PillButton](#pillbutton)
  - [AmbientButton](#ambientbutton)
  - [LinkButton](#linkbutton)
  - [Chip](#chip)
  - [Using the button styles directly](#using-the-button-styles-directly)
- [Controls](#controls)
  - [Checkbox, radio and radio pill toggles](#checkbox-radio-and-radio-pill-toggles)
  - [RadioGroupView](#radiogroupview)
  - [SegmentedControl](#segmentedcontrol)
  - [MultipleChoiceView](#multiplechoiceview)
  - [StepSlider](#stepslider)
  - [StepTimerControl](#steptimercontrol)
  - [PickerField](#pickerfield)
  - [TimePickerView](#timepickerview)
  - [InputField](#inputfield)
  - [EditableTitleView](#editabletitleview)
- [Views](#views)
  - [ActionBannerView](#actionbannerview)
  - [MilestoneBubbleView](#milestonebubbleview)
  - [StepRowView](#steprowview)
  - [BulletView](#bulletview)
  - [IconText and inline image text](#icontext-and-inline-image-text)
  - [CyclingPillLabel](#cyclingpilllabel)
  - [CyclingImageView](#cyclingimageview)
  - [RingImageView and BubbleView](#ringimageview-and-bubbleview)
- [Cards](#cards)
  - [OnboardingReminderCard](#onboardingremindercard)
  - [EmptyStateCardView](#emptystatecardview)
  - [PermissionCard](#permissioncard)
  - [TableViewCard](#tableviewcard)
  - [Custom dashboard cards](#custom-dashboard-cards)
- [Presentations](#presentations)
  - [Custom alert and action sheet](#custom-alert-and-action-sheet)
  - [Toast](#toast)
  - [Tooltip](#tooltip)
  - [Bottom panel](#bottom-panel)
  - [Activity overlay](#activity-overlay)
  - [Full-screen modal](#full-screen-modal)
- [DeclarativeList](#declarativelist)
  - [Row types](#row-types)
  - [Section builders](#section-builders)
  - [Headers and footers](#headers-and-footers)
- [DeclarativeGrid](#declarativegrid)
- [Protocols reference](#protocols-reference)

## Installation

Add the package in Xcode with **File › Add Package Dependencies…** and enter the repository URL:

```
https://github.com/navneetverma/ReusableUIKit.git
```

Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/navneetverma/ReusableUIKit.git", branch: "main")
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "ReusableUI", package: "ReusableUIKit")
    ])
]
```

## Setup

Import the module wherever you use it:

```swift
import ReusableUI
import SwiftUI
```

Fonts register themselves the first time they are used. To make sure they're available everywhere, including code that refers to them by name, register them at launch. You can also tint system controls with the theme accent:

```swift
@main
struct MyApp: App {

    init() {
        registerReusableUIFonts()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .tint(Color.SS.accent)
        }
    }
}
```

## Foundation

### Text styles

`TextStyle` bundles font, weight, color, line height, text case and underline. Apply one with `.textStyle(_:)`. Every style scales with Dynamic Type.

```swift
Text("Welcome back").textStyle(.headline1)
Text("Your account").textStyle(.title2)
Text("Some body copy").textStyle(.body1)
Text("Read the terms").textStyle(.link1)
```

| Style | Size | Weight | Notes |
| --- | --- | --- | --- |
| `headline1` | 26 | light | |
| `headline2` | 20 | regular | |
| `title1` | 20 | light | |
| `title2` | 16 | regular | |
| `title3` | 14 | medium | |
| `title4` | 12 | regular | uppercase |
| `body1` | 16 | light | |
| `body2` | 16 | regular | |
| `body3` | 14 | regular | |
| `body4` | 14 | light | |
| `label1` | 14 | regular | |
| `label2` | 14 | regular | uppercase |
| `label3` | 12 | medium | |
| `label4` | 10 | regular | |
| `message1` | 12 | light | |
| `message2` | 12 | regular | |
| `button1` | 16 | medium | |
| `link1` | 16 | medium | dark, underlined |
| `link2` | 14 | medium | dark, underlined |

Use the modifier methods to derive a variant without defining a new style:

```swift
Text("Error").textStyle(.body3.colored(Color.SS.error))
Text("Bold body").textStyle(.body1.weighted(.medium))
Text("Section").textStyle(.body3.cased(.uppercase))
Text("Tap here").textStyle(.body2.underlined())
```

You can also define your own:

```swift
let caption = TextStyle(size: 11, weight: .light, color: Color.SS.Grey.medium, relativeTo: .caption2)
```

### Colors

The palette lives under `Color.SS`. It uses a "Coral" theme modeled on modern travel and marketplace apps such as Airbnb: a coral-red accent on white surfaces, near-black text, and neutral greys.

| Token | Hex | Used for |
| --- | --- | --- |
| `Color.SS.accent` | `#FF385C` | Primary brand color: primary CTAs, selection, focus |
| `Color.SS.accentPressed` | `#E31C5F` | Pressed state of accent controls |
| `Color.SS.accentLight` | `#FF8FA3` | Secondary emphasis |
| `Color.SS.accentSoft` | `#FFF0F3` | Tinted backgrounds behind accent content |
| `Color.SS.onAccent` | `#FFFFFF` | Text and icons on top of the accent |
| `Color.SS.upsell` | `#6E2BD9` | Premium / promotional emphasis |
| `Color.SS.upsellPressed` | `#5A1FB8` | Pressed state of upsell controls |
| `Color.SS.success` | `#008A05` | Success states |
| `Color.SS.Yellow.base` | `#FFB400` | Warnings |
| `Color.SS.Red.base` | `#C13515` | Errors and destructive actions |
| `Color.SS.Grey.dark` | `#222222` | Primary text |
| `Color.SS.Grey.medium` | `#717171` | Secondary text |
| `Color.SS.Grey.light` | `#B0B0B0` | Borders, placeholders, disabled text |
| `Color.SS.Grey.basic` | `#EBEBEB` | Disabled fills, tracks, dividers |
| `Color.SS.Grey.cool` | `#F7F7F7` | Screen background |
| `Color.SS.Grey.white` | `#FFFFFF` | Cards and surfaces |
| `Color.SS.accentGradient` | `#E61E4D` → `#D70466` | Fill for primary CTA buttons (`accentGradientPressed` while pressed) |

There are also semantic aliases: `Color.SS.defaultText`, `appTint`, `viewBackground`, `listBackground`, `listHeader` and `error`. Components only use the tokens, so you can re-theme the whole library by editing `Sources/ReusableUI/Extensions/Color+SS.swift`.

You can create colors from hex values:

```swift
let brand = Color(hex: 0xFF385C)
let fromString = Color(hex: "#FF385C")   // optional
```

### Fonts

To use the typeface without a `TextStyle`:

```swift
Text("Scales with Dynamic Type")
    .font(Font.SS.font(size: 18, weight: .medium, relativeTo: .headline))

Text("Fixed size")
    .font(Font.SS.fixedFont(size: 12, weight: .light))
```

The available weights are `.ultraLight`, `.light`, `.regular` and `.medium`.

## Buttons

All buttons use the environment's `isEnabled`, so `.disabled(true)` gives them their disabled look. Buttons that take a `disabledTitle` show that text while disabled.

The buttons follow the theme's visual language. Titles are in sentence case. Coral is reserved for the main call to action, and secondary actions use dark ink. Corners are rounded, and buttons shrink slightly when pressed.

### CTAButton

A call-to-action button. It can show an icon, a disabled title, and a loading spinner. To make it full width, add `.frame(maxWidth: .infinity)` to the label, or wrap it in a container that stretches.

| Priority | Look |
| --- | --- |
| `.primary` | Filled with the coral brand gradient (`Color.SS.accentGradient`), 12pt rounded corners and a soft colored shadow |
| `.secondary` | White background with a 1pt dark outline and dark text |
| `.tertiary` | Dark underlined text with no background |

The `.alert`, `.upsell` and `.white` styles swap the coral or dark ink for red, purple or white.

```swift
CTAButton("Continue") { submit() }
CTAButton("Cancel", priority: .secondary) { cancel() }
CTAButton("Skip", priority: .tertiary) { skip() }
CTAButton("Delete", style: .alert) { delete() }
CTAButton("Upgrade", image: Image(systemName: "star.fill"), style: .upsell) { upgrade() }
CTAButton("Save", isLoading: isSaving) { save() }
CTAButton("Continue", disabledTitle: "Fill in all fields") { submit() }
    .disabled(!isFormValid)
```

| Parameter | Values |
| --- | --- |
| `priority` | `.primary` (default), `.secondary`, `.tertiary` |
| `style` | `.default`, `.alert`, `.upsell`, `.white` |

### PillButton

A compact capsule button with a capitalized title. The default style is a white pill with a hairline border and a light shadow; the border darkens when pressed. The `.alert` and `.upsell` styles use a soft tint of red or purple.

```swift
PillButton("Follow") { follow() }
PillButton("Remove", style: .alert) { remove() }
PillButton("Boost", image: Image(systemName: "bolt.fill"), style: .upsell) { boost() }
```

Styles: `.default`, `.alert`, `.upsell`.

### AmbientButton

A text-only button for low-emphasis actions such as "Not now". The default style is dark underlined text, `.dismiss` is muted grey with no underline, and `.white` is for dark or colored backgrounds.

```swift
AmbientButton("Learn more") { showInfo() }
AmbientButton("Not now", style: .dismiss) { dismiss() }
```

Styles: `.default`, `.dismiss`, `.white`.

### LinkButton

A dark, medium-weight underlined link. You can add a grey label before it, on the same line or stacked above. Links are dark rather than coral because small coral text on white doesn't have enough contrast.

```swift
LinkButton("Learn more") { openHelp() }

// "Already have an account? Sign in"
LinkButton("Sign in", label: .init("Already have an account?")) { signIn() }

// Label stacked above a small link
LinkButton("Contact support", label: .init("Need help?", position: .stacked), size: .small) { contact() }
```

| Parameter | Values |
| --- | --- |
| `style` | `.default`, `.white` |
| `size` | `.default`, `.small` |
| `label.position` | `.inline` (default), `.stacked` |

### Chip

A small, non-interactive capsule tag that uses the `label3` text style (12pt medium).

```swift
Chip("New")
Chip("Expired", style: .alert)
Chip("Pro", image: Image(systemName: "star.fill"), style: .upsell)
Chip("Draft", style: .gray)
Chip("Pending", style: .yellow)
Chip("Beta", titleStyle: .label4.cased(.uppercase))   // custom text style
```

### Using the button styles directly

The CTA, pill and ambient looks are also available as `ButtonStyle`s, so you can use them with any `Button`:

```swift
Button("Continue") { }.buttonStyle(.cta)
Button("Cancel") { }.buttonStyle(.cta(.secondary))
Button("Delete") { }.buttonStyle(.cta(.primary, style: .alert))
Button("Follow") { }.buttonStyle(.pill)
Button("Remove") { }.buttonStyle(.pill(.alert))
Button("Not now") { }.buttonStyle(.ambient(.dismiss))
```

## Controls

### Checkbox, radio and radio pill toggles

Three `ToggleStyle`s you can apply to any `Toggle`. A selected `.radioPill` is filled dark with white text, like a filter chip; an unselected one is white with a hairline border.

```swift
@State private var remember = true

Toggle("Remember me", isOn: $remember)
    .toggleStyle(.checkbox)
```

A radio group built from toggles:

```swift
@State private var selection = Frequency.daily

ForEach(Frequency.allCases, id: \.self) { option in
    Toggle(option.title, isOn: Binding(
        get: { selection == option },
        set: { if $0 { selection = option } }
    ))
    .toggleStyle(.radio)          // or .radioPill
}
```

You can change the size with `CheckboxToggleStyle(size:lineWidth:)` and `RadioToggleStyle(size:lineWidth:innerGap:)`.

### RadioGroupView

A scrolling row (or column) of radio pills with a single selection. The option type must conform to [`RadioOptionConvertible`](#protocols-reference).

```swift
enum Frequency: String, CaseIterable, Hashable, RadioOptionConvertible {
    case daily, weekly, monthly
    var title: String { rawValue.capitalized }
    var description: String? { nil }
}

@State private var frequency: Frequency? = .weekly

// One pill per case
RadioGroupView(selection: $frequency)

// An explicit list of options, laid out vertically
RadioGroupView(axis: .vertical, options: [.daily, .weekly], selection: $frequency)

// Custom content for each option
RadioGroupView(options: Frequency.allCases, selection: $frequency) { option, isOn in
    Toggle(option.title, isOn: isOn).toggleStyle(.radio)
}
```

### SegmentedControl

A capsule control with a grey track and a raised white thumb that slides to the selected segment.

```swift
@State private var segment = 0

SegmentedControl(selection: $segment, titles: ["Day", "Week", "Month"])

// With icons
SegmentedControl(selection: $segment, segments: [
    .init("List", image: Image(systemName: "list.bullet")),
    .init("Grid", image: Image(systemName: "square.grid.2x2"))
])
```

### MultipleChoiceView

A row of equal-width circular buttons for choosing one or more options, such as days of the week. Each button shows the option's `localizedDescription`, which is usually a short label like "M". Options must be `Hashable` and conform to [`LocalizedStringConvertible`](#protocols-reference).

```swift
@State private var choices: [Frequency] = [.daily]

MultipleChoiceView(options: Frequency.allCases, selection: $choices)

// Single selection
MultipleChoiceView(options: Frequency.allCases, selection: $choices, allowsMultipleSelection: false)
```

### StepSlider

A slider that snaps to a fixed set of options. Options conform to [`SliderOptionConvertible`](#protocols-reference), and only `title` is required.

```swift
struct TextSizeOption: SliderOptionConvertible {
    let title: String
}

@State private var size = 1

StepSlider(options: ["Small", "Medium", "Large"].map(TextSizeOption.init), selection: $size)
```

### StepTimerControl

A minus/plus stepper that shows a duration.

```swift
@State private var duration: TimeInterval = 90

StepTimerControl(value: $duration, in: 30...300, step: 30)
```

### PickerField

A titled field that opens a menu of options. Options conform to `PickerMenuOption`, which is just a `Hashable` type with a `rawValue: String`, so a `String` enum works.

```swift
enum Category: String, PickerMenuOption, CaseIterable {
    case work = "Work", personal = "Personal", shopping = "Shopping"
}

@State private var category: Category?

PickerField("Category",
            options: Category.allCases,
            selection: $category,
            placeholder: "Choose a category",
            hasError: showErrors && category == nil)
```

### TimePickerView

```swift
@State private var time = TimePickerView.Time(hour: 9, minute: 0)

TimePickerView(selection: $time, minuteInterval: 15)
```

### InputField

A titled text field. It supports secure entry with a show/hide toggle, a character limit, validation, external errors, and focus control.

```swift
@State private var email = ""
@State private var password = ""

InputField("Email",
           text: $email,
           placeholder: "name@example.com",
           validator: { $0.contains("@") ? nil : "Enter a valid email address." },
           submitLabel: .next) {
    // onSubmit
}

InputField("Password",
           text: $password,
           isSecureEntry: true,
           characterLimit: 20,
           error: serverError)
```

| Parameter | Purpose |
| --- | --- |
| `validator` | Returns an error message for the current text, or `nil` if it's valid. |
| `error` | An external error message, for example from a server. |
| `isFocused` | A `Binding<Bool>` that lets you control focus from outside. |
| `appearance` | `InputFieldAppearance(visibleIcon:invisibleIcon:)` sets custom show/hide icons for secure fields. |

To move focus between fields, keep an enum in state and give each field a `Binding<Bool>`:

```swift
enum Field { case email, password }
@State private var focus: Field?

func focusBinding(_ field: Field) -> Binding<Bool> {
    Binding(get: { focus == field }, set: { focus = $0 ? field : (focus == field ? nil : focus) })
}

InputField("Email", text: $email, isFocused: focusBinding(.email), submitLabel: .next) { focus = .password }
InputField("Password", text: $password, isSecureEntry: true, isFocused: focusBinding(.password)) { focus = nil }
```

### EditableTitleView

An image above a title that the user can tap to rename.

```swift
@State private var albumTitle = "Summer Trip"

EditableTitleView(title: $albumTitle,
                  image: Image(systemName: "photo.stack"),
                  statusImage: Image(systemName: "checkmark.seal.fill"),
                  maximumLength: 30) { newTitle in
    save(newTitle)
}
```

## Views

### ActionBannerView

A colored banner with optional action text. `AlertStyle` can be `.info`, `.warning` or `.alert`.

```swift
ActionBannerView(style: .warning, body: "Your storage is almost full.", actionTitle: "Manage") {
    openStorage()
}
```

### MilestoneBubbleView

```swift
MilestoneBubbleView(title: "Account created",
                    body: "You're signed in and ready to go",
                    icon: Image(systemName: "person.crop.circle"),
                    isCompleted: true)
```

### StepRowView

A numbered or bulleted instruction row. Text items support Markdown.

```swift
StepRowView(labelStyle: .bullet, stepIndex: 1, items: [.text("Open **Settings**.")])
StepRowView(labelStyle: .text, stepIndex: 2, items: [
    .text("Tap **Notifications** and turn on alerts."),
    .image(Image("notifications-screenshot")),
    .text("Small print", .message1)
])
```

Label styles: `.bullet`, `.text` (shows the step number) and `.none`. Items can be `.text(_:_:)`, `.image(_:)` or `.custom(AnyView)`.

### BulletView

A title followed by a bulleted list and an optional button. Bullets conform to `BulletItem`:

```swift
struct Bullet: BulletItem {
    let title: String
    let bulletIcon: Image? = Image(systemName: "checkmark.circle")
}

BulletView(title: "What you'll need",
           bullets: [Bullet(title: "Your email address"), Bullet(title: "About 2 minutes")],
           buttonTitle: "Get started") {
    start()
}
```

### IconText and inline image text

```swift
// Icon next to styled text
IconText("Verified", style: .label1, icon: Image(systemName: "checkmark.seal"), iconTint: Color.SS.success)

// An inline image that wraps with the text
Text("Tap to add", image: Image(systemName: "plus.circle"), placement: .trailing)
```

### CyclingPillLabel

A pill that cross-fades between messages. You control the index, and the static helpers make moving through the messages easy:

```swift
@State private var index = 0
let values = ["Loading…", "Syncing your data…", "Almost done…"]

CyclingPillLabel(values: values, index: index)
    .onTapGesture {
        index = CyclingPillLabel.nextIndex(after: index, count: values.count, cycles: true)
    }
```

### CyclingImageView

Cross-fades between local or remote images.

```swift
@State private var imageIndex = 0

CyclingImageView(images: [
    .local(name: "onboarding-1"),
    .remote(URL(string: "https://example.com/onboarding-2.png")!)
], index: $imageIndex)
```

### RingImageView and BubbleView

A circular image with an optional badge. Use the dotted line for placeholder or "add" states. `BubbleView` adds a title underneath and works well in a [`DeclarativeGrid`](#declarativegrid).

```swift
RingImageView(image: Image(systemName: "bell"), badgeText: "3")
    .frame(width: 72)

RingImageView(image: Image(systemName: "plus"), isDottedLine: true)
    .frame(width: 72)

BubbleView(title: "Photos", image: Image(systemName: "photo"), badgeText: "12")
```

## Cards

### OnboardingReminderCard

A dismissible reminder card. You can show a "last call" message after the user taps the secondary button. It's driven by an `@Observable` view model.

```swift
@State private var reminder = OnboardingReminderCardViewModel(
    title: "Complete your profile",
    subtitle: "Add a photo and a short bio so people know it's you.",
    leadingImage: Image(systemName: "person.crop.circle.badge.plus"),
    primaryButtonText: "Continue",
    primaryButtonAction: { openProfileEditor() },
    secondaryButtonText: "Not now",
    lastCallBody: "You can finish your profile any time from Settings.",
    lastCallButtonText: "Got it")

OnboardingReminderCard(viewModel: reminder)
```

You can control the card from code with `display()`, `displayLastCall()`, `finish()` and `tappedPrimaryAction()`. To react to state changes, either set `onViewStateChange` or subclass the view model and override `viewStateUpdated(_:)`.

### EmptyStateCardView

```swift
EmptyStateCardView(title: "No photos yet",
                   subtitle: "Photos you add will appear here.",
                   leadingImage: Image(systemName: "photo.on.rectangle"),
                   trailingImage: Image(systemName: "chevron.right"))

EmptyStateCardView(title: "No events today",
                   leadingImage: Image(systemName: "calendar"),
                   cardStyle: .secondary)   // white background, accent content
```

### PermissionCard

Asks the user to turn on a permission. The icon tint changes once it's enabled.

```swift
PermissionCard(icon: Image(systemName: "bell"),
               body: "Get notified when someone replies to you.",
               isEnabled: notificationsOn,
               buttonTitle: "Turn on") {
    requestNotifications()
}
```

You can change the tints with `enabledColor:` and `disabledColor:`.

### TableViewCard

A card that lists items, shows the first `collapsedCount` of them, and has a "Show more / Show less" toggle.

```swift
@State private var isExpanded = false

TableViewCard(items: folders,
              collapsedCount: 3,
              isExpanded: $isExpanded,
              toggleTitle: { $0 ? "Collapse" : "See all" },
              onSelect: { folder in open(folder) }) { folder in
    Text(folder.name)
        .textStyle(.title2)
        .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
        .padding(.horizontal, 24)
}
```

### Custom dashboard cards

To give any view the standard card background, corner radius and shadow:

```swift
VStack { /* ... */ }
    .padding()
    .dashboardCard()                       // white background
    .dashboardCard(background: Color.SS.accentSoft)
```

## Presentations

All presentations are view modifiers driven by state.

### Custom alert and action sheet

```swift
@State private var showDelete = false

.customAlert(isPresented: $showDelete,
             supertitle: "Delete document",
             supertitleStyle: .alert,
             title: "Delete \"Q3 Report\"?",
             message: .plain("It will be permanently removed. This can't be undone."),
             actions: [
                 AlertAction(title: "Delete", style: .destructive) { deleteDocument() },
                 AlertAction(title: "Keep document", style: .cancel)
             ])
```

For an action sheet pinned near the bottom of the screen, pass `style: .actionSheet`:

```swift
.customAlert(isPresented: $showSort,
             style: .actionSheet,
             title: "Sort documents by",
             actions: [
                 AlertAction(title: "Name") { sort(.name) },
                 AlertAction(title: "Date modified") { sort(.date) },
                 AlertAction(title: "Cancel", style: .cancel)
             ])
```

- `message` accepts `.plain(String)` or `.attributed(AttributedString)`.
- `AlertAction` styles are `.default`, `.cancel` and `.destructive`. Pass `isEnabled: false` to disable an action.
- Tapping an action dismisses the alert. You can also use `CustomAlert(...)` directly as a view.

### Toast

Shows a message at the bottom of the screen, announces it to VoiceOver, and hides it automatically.

```swift
.toast(isPresented: $showToast,
       title: "Your changes have been saved",
       icon: Image(systemName: "checkmark.circle.fill"),
       duration: 2)
```

### Tooltip

Shows a bubble centered above the view it's attached to. Pass `duration: nil` to keep it visible until you set `isPresented` to `false`.

```swift
CTAButton("Show me a tip", priority: .secondary) { showTip.toggle() }
    .tooltip(isPresented: $showTip, title: "Tip: swipe left on any document to archive it.")
```

### Bottom panel

A sheet with rounded corners. Tapping outside or swiping down dismisses it.

```swift
.bottomPanel(isPresented: $showPanel, height: .automatic) {
    VStack(spacing: 16) {
        Text("Upgrade to Pro").textStyle(.headline2)
        CTAButton("Yearly – save 20%", style: .upsell) { showPanel = false }
        AmbientButton("Not now", style: .dismiss) { showPanel = false }
    }
    .padding(24)
}
```

Heights: `.default` (75% of the screen), `.automatic` (fits the content), `.custom(CGFloat)`.

### Activity overlay

A full-screen loading overlay that cycles through messages. It is shown for as long as `isPresented` is `true`.

```swift
.activityOverlay(isPresented: isSyncing,
                 messages: ["Connecting…", "Syncing your documents…", "Almost done…"],
                 messageInterval: 2)
```

### Full-screen modal

A full-screen cover with a clear background that fades in. Your content provides its own backdrop.

```swift
.fullScreenModal(isPresented: $showModal) {
    ZStack {
        Color.black.opacity(0.6).ignoresSafeArea()
        MyModalContent()
    }
}
```

## DeclarativeList

`DeclarativeList` builds a settings-style list from an array of `ListSection`s. Each section has an optional header and footer and an array of `ListRow`s, which you create with static factory methods.

```swift
DeclarativeList(sections: [
    ListSection(id: "general",
                header: .text("General"),
                rows: [
                    .toggle(title: "Push notifications", state: { $0 ? "On" : "Off" }, isOn: $alerts),
                    .inputField(title: "Name", text: $name, maxCharacters: 14),
                    .detail(title: "Plan", detail: "Pro"),
                    .cell(title: "Sounds", accessory: .disclosureIndicator) { openSounds() }
                ],
                footer: .text("You can change these preferences at any time.")),
    .radio(id: "mode", header: .text("Frequency"), selection: $mode),
    .checkbox(id: "days", header: .text("Reminders"), selection: $days)
], style: .insetGrouped)
```

List styles: `.plain`, `.grouped` (default) and `.insetGrouped`.

### Row types

Every factory accepts an optional `id:`. By default the row uses its title or text as its ID, so pass an explicit `id` if two rows in a section have the same title.

| Factory | Description |
| --- | --- |
| `.cell(title:accessory:didTap:)` | A basic tappable row. |
| `.imageCell(title:subtitle:accessory:leadingImage:trailingImage:tintColor:didTap:)` | A row with leading and/or trailing images. |
| `.detail(title:subtitle:detail:detailImage:accessory:didTap:)` | A title with a trailing detail value. |
| `.creditCard(title:detail:cardImage:accessory:didTap:)` | A detail row with a card brand image. |
| `.subtitle(title:detail:accessory:didTap:)` | A title with the detail underneath. |
| `.checkmark(title:isOn:)` | A row with a checkmark when it's selected. |
| `.toggle(title:state:rowSubview:isOn:)` | A switch. `state` returns the text shown next to it. `rowSubview` adds content underneath. |
| `.inputField(title:text:placeholder:leadingImage:isSecure:isEditable:maxCharacters:onSubmit:)` | An inline text field. |
| `.textWithButton(text:buttonTitle:didTap:)` | Text with a trailing button. |
| `.radioButton(title:detail:isOn:)` | A radio row. |
| `.radioPillButton(title:isOn:)` | A radio pill row. |
| `.checkboxButton(title:detail:isOn:)` | A checkbox row. |
| `.slider(title:detail:options:selection:)` | An embedded `StepSlider`. |
| `.timer(title:detail:range:step:value:)` | An embedded `StepTimerControl`. |
| `.actionRequired(title:subtitle:actionRequired:accessory:didTap:)` | A row that can be flagged as needing attention. |
| `.urgentAction(text:actionTitle:action:)` | An alert-styled call to action. |
| `.custom(id:didTap:content:)` | Any SwiftUI content. |

`RowAccessory` can be `.none`, `.disclosureIndicator` or `.checkmark`.

To put content under a toggle row, pass a `rowSubview`:

```swift
.toggle(title: "Location",
        rowSubview: .customRowStack(subtitle: "Used for nearby results", warning: locationWarning),
        isOn: $locationOn)

.toggle(title: "Backups", rowSubview: .custom { Text("Last backup: today") }, isOn: $backupsOn)
```

### Section builders

These builders create a whole section from a `CaseIterable` enum, one row per case:

```swift
// Single selection with radio buttons (Option: CaseIterable & Hashable & RadioOptionConvertible)
.radio(header: .text("Frequency"), selection: $mode)

// Single selection with radio pills
.radioPill(header: .text("Frequency"), selection: $mode)

// Multiple selection with checkboxes (selection: Binding<Set<Option>>)
.checkbox(header: .text("Reminders"), selection: $days)

// Checkmark rows (Option: CaseIterable & Hashable & CustomStringConvertible)
.checklist(header: .text("Days"), selection: $days, allowsMultipleSelection: true)
```

### Headers and footers

`HeaderFooterConfiguration` works for both headers and footers:

```swift
.text("General")
.textWithImage("Timing", image: Image(systemName: "timer"))
.poiBanner("Your subscription expires in 3 days.", style: .warning, buttonTitle: "Renew", action: { renew() })
.custom { MyHeaderView() }
```

You can also use the header views on their own: `LabelAndImageHeaderFooterView(title:image:)` and `POIBannerHeaderFooterView(text:style:buttonTitle:action:)`.

## DeclarativeGrid

`DeclarativeGrid` builds a grid of sections. Each section can have a header and footer. Cells can hold any view and can have an optional tap handler.

```swift
DeclarativeGrid(sections: [
    GridSection(id: "library", cells: [
        GridCell(id: "photos") { BubbleView(title: "Photos", image: Image(systemName: "photo"), badgeText: "12") },
        GridCell(id: "music") { BubbleView(title: "Music", image: Image(systemName: "music.note")) },
        GridCell(id: "add", onSelect: { addFolder() }) {
            BubbleView(title: "Add", image: Image(systemName: "plus"), isDottedLine: true)
        }
    ]) {
        Text("Library").textStyle(.headline2)
    }
], layout: GridLayout(columnCount: 3, cellHeight: 130, spacing: 16))
```

`GridLayout` sets the number of columns, an optional fixed cell height, and the spacing (default 8). Use `GridSection(id:cells:)` for a section without a header, or `GridSection(id:cells:header:footer:)` to add a header and footer.

## Protocols reference

| Protocol | Requirements | Used by |
| --- | --- | --- |
| `RadioOptionConvertible` | `title: String`, `description: String?` | `RadioGroupView`, `.radio`, `.radioPill`, `.checkbox` sections |
| `LocalizedStringConvertible` | `localizedDescription: String?` | `MultipleChoiceView` |
| `SliderOptionConvertible` | `title: String` (optional: `description`, `image`, `imageCaption`, `note`) | `StepSlider`, `.slider` rows |
| `PickerMenuOption` | `Hashable`, `rawValue: String` | `PickerField` |
| `BulletItem` | `title: String`, `bulletIcon: Image?` | `BulletView` |

## License

ReusableUI is available under the MIT license. See [LICENSE](LICENSE) for details.
