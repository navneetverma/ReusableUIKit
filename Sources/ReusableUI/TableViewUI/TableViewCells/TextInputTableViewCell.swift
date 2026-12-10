//
//  TextInputTableViewCell.swift
//
//
//  Created by Navneet Verma on 11/3/20.
//

import SwiftUI

/// A title with a right-aligned text field. Tapping anywhere in the row focuses the field.
struct TextInputRow: View {

    let title: String
    @Binding var text: String
    let placeholder: String
    let leadingImage: Image?
    let isSecure: Bool
    let isEditable: Bool
    let maxCharacters: Int?
    let onSubmit: (() -> Void)?

    @FocusState private var isFocused: Bool

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            leadingImage
            Text(title)
                .textStyle(.title2)
            Spacer(minLength: 8)
            field
                .font(TextStyle.body1.font)
                .foregroundStyle(isEditable ? Color.SS.accent : Color.SS.Grey.light)
                .multilineTextAlignment(.trailing)
                .focused($isFocused)
                .disabled(!isEditable)
                .onSubmit { onSubmit?() }
        }
        .padding(.vertical, 16)
        .contentShape(Rectangle())
        .onTapGesture {
            if isEditable { isFocused = true }
        }
        .onChange(of: text) { _, newValue in
            text = Self.limited(newValue, to: maxCharacters)
        }
    }

    @ViewBuilder
    private var field: some View {
        let prompt = Text(placeholder).foregroundStyle(Color.SS.Grey.light)
        if isSecure {
            SecureField(title, text: $text, prompt: prompt)
        } else {
            TextField(title, text: $text, prompt: prompt)
        }
    }

    /// Truncates `text` to `limit` characters when a limit is set.
    static func limited(_ text: String, to limit: Int?) -> String {
        guard let limit, text.count > limit else { return text }
        return String(text.prefix(limit))
    }

}
