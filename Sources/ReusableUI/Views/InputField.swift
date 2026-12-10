//
//  InputField.swift
//
//
//  Created by Navneet Verma on 10/27/20.
//

import SwiftUI

/// Icons for the show/hide toggle of a secure `InputField`.
public struct InputFieldAppearance: Sendable {
    /// Shown while the text is visible.
    public let visibleIcon: Image?
    /// Shown while the text is hidden.
    public let invisibleIcon: Image?

    public init(visibleIcon: Image?, invisibleIcon: Image?) {
        self.visibleIcon = visibleIcon
        self.invisibleIcon = invisibleIcon
    }
}

/// A titled text field with validation, an error message, optional secure entry and a character limit.
///
/// Chain several fields by giving each an `isFocused` binding derived from one focus enum,
/// and moving focus in `onSubmit`:
/// ```swift
/// InputField("Email", text: $email, isFocused: focusBinding(.email), submitLabel: .next) { focus = .password }
/// ```
public struct InputField: View {

    let title: String?
    let placeholder: String
    @Binding var text: String
    let isSecureEntry: Bool
    let characterLimit: Int?
    /// An error that stays until the caller clears it. Takes priority over validation errors.
    let error: String?
    /// Returns an error message for invalid text, or `nil` when valid. Runs when editing ends.
    let validator: ((String) -> String?)?
    let appearance: InputFieldAppearance?
    let externalFocus: Binding<Bool>?
    let submitLabel: SubmitLabel
    let onSubmit: (() -> Void)?

    @State private var validationError: String?
    @State private var isTextVisible = false
    @FocusState private var isFocused: Bool

    public init(_ title: String?,
                text: Binding<String>,
                placeholder: String = "",
                isSecureEntry: Bool = false,
                characterLimit: Int? = nil,
                error: String? = nil,
                validator: ((String) -> String?)? = nil,
                appearance: InputFieldAppearance? = nil,
                isFocused: Binding<Bool>? = nil,
                submitLabel: SubmitLabel = .done,
                onSubmit: (() -> Void)? = nil) {
        self.title = title
        self._text = text
        self.placeholder = placeholder
        self.isSecureEntry = isSecureEntry
        self.characterLimit = characterLimit
        self.error = error
        self.validator = validator
        self.appearance = appearance
        self.externalFocus = isFocused
        self.submitLabel = submitLabel
        self.onSubmit = onSubmit
    }

    private var displayedError: String? {
        error ?? validationError
    }

    private var borderColor: Color {
        if displayedError != nil { return Color.SS.Red.light }
        return isFocused ? Color.SS.accent : Color.SS.Grey.light
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            if let title {
                Text(title)
                    .textStyle(TextStyle.label1.colored(Color.SS.Grey.medium))
            }
            HStack(spacing: 5) {
                field
                    .font(TextStyle.body2.font)
                    .foregroundStyle(Color.SS.defaultText)
                    .tint(Color.SS.accent)
                    .focused($isFocused)
                    .submitLabel(submitLabel)
                    .onSubmit { onSubmit?() }
                if isSecureEntry {
                    visibilityToggle
                }
            }
            .padding(15)
            .background(RoundedRectangle(cornerRadius: 3).fill(Color.SS.Grey.white))
            .overlay(RoundedRectangle(cornerRadius: 3).strokeBorder(borderColor, lineWidth: 1))
            .contentShape(Rectangle())
            .onTapGesture { isFocused = true }

            if let displayedError {
                Text(displayedError)
                    .textStyle(TextStyle.message2.colored(Color.SS.Red.light))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .onChange(of: text) { _, newValue in
            validationError = nil
            if let characterLimit, newValue.count > characterLimit {
                text = String(newValue.prefix(characterLimit))
            }
        }
        .onChange(of: isFocused) { _, focused in
            if externalFocus?.wrappedValue != focused {
                externalFocus?.wrappedValue = focused
            }
            if !focused, error == nil {
                validate()
            }
        }
        .onChange(of: externalFocus?.wrappedValue) { _, focused in
            if let focused, focused != isFocused {
                isFocused = focused
            }
        }
        .onAppear {
            if externalFocus?.wrappedValue == true {
                isFocused = true
            }
        }
    }

    @ViewBuilder
    private var field: some View {
        let prompt = Text(placeholder).foregroundStyle(Color.SS.Grey.light)
        if isSecureEntry && !isTextVisible {
            SecureField(title ?? placeholder, text: $text, prompt: prompt)
        } else {
            TextField(title ?? placeholder, text: $text, prompt: prompt)
        }
    }

    private var visibilityToggle: some View {
        Button {
            isTextVisible.toggle()
        } label: {
            if let appearance, let icon = isTextVisible ? appearance.visibleIcon : appearance.invisibleIcon {
                icon
            } else {
                Text(isTextVisible ? "Hide" : "Show")
                    .textStyle(.label1)
            }
        }
        .buttonStyle(.plain)
        .foregroundStyle(Color.SS.accent)
        .accessibilityLabel(Text(isTextVisible ? "Hide password" : "Show password"))
    }

    private func validate() {
        validationError = validator?(text)
    }

}

private enum PreviewField: Hashable {
    case email
    case password
}

#Preview {
    @Previewable @State var email = ""
    @Previewable @State var password = ""
    @Previewable @State var focus: PreviewField? = .email

    func focusBinding(_ field: PreviewField) -> Binding<Bool> {
        Binding(get: { focus == field }, set: { focus = $0 ? field : (focus == field ? nil : focus) })
    }

    return VStack(spacing: 16) {
        InputField("Email",
                   text: $email,
                   placeholder: "name@example.com",
                   validator: { $0.contains("@") ? nil : "Enter a valid email address." },
                   isFocused: focusBinding(.email),
                   submitLabel: .next) { focus = .password }
        InputField("Password",
                   text: $password,
                   isSecureEntry: true,
                   characterLimit: 20,
                   isFocused: focusBinding(.password)) { focus = nil }
    }
    .padding()
}
