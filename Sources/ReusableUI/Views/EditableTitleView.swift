//
//  EditableTitleView.swift
//
//
//  Created by Navneet Verma on 2/3/21.
//

import SwiftUI

/// An icon above an editable, centered title, with an optional status image below.
/// Useful for naming something in place, such as a profile, album or project.
public struct EditableTitleView: View {

    @Binding var title: String
    let image: Image
    let statusImage: Image?
    let maximumLength: Int
    /// Called when editing ends and the title changed.
    let onCommit: ((String) -> Void)?

    @FocusState private var isEditing: Bool
    @State private var titleAtStartOfEditing = ""

    public init(title: Binding<String>,
                image: Image,
                statusImage: Image? = nil,
                maximumLength: Int = 30,
                onCommit: ((String) -> Void)? = nil) {
        self._title = title
        self.image = image
        self.statusImage = statusImage
        self.maximumLength = maximumLength
        self.onCommit = onCommit
    }

    public var body: some View {
        VStack(spacing: 10) {
            image
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 40)
                .foregroundStyle(Color.SS.accent)
            HStack(spacing: 5) {
                TextField(text: $title, prompt: Text("EditableTitleView.TextField.Placeholder", bundle: .module)) {
                    Text("EditableTitleView.TextField.Placeholder", bundle: .module)
                }
                .textStyle(.headline2)
                .multilineTextAlignment(.center)
                .fixedSize()
                .focused($isEditing)
                .submitLabel(.done)
                Button {
                    isEditing = true
                } label: {
                    Image("EditText", bundle: .module)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("Edit title"))
            }
            if let statusImage {
                statusImage
                    .resizable()
                    .scaledToFit()
                    .frame(width: 25, height: 25)
                    .foregroundStyle(Color.SS.accent)
            }
        }
        .onChange(of: title) { _, newValue in
            if newValue.count > maximumLength {
                title = String(newValue.prefix(maximumLength))
            }
        }
        .onChange(of: isEditing) { _, editing in
            if editing {
                titleAtStartOfEditing = title
            } else if title != titleAtStartOfEditing {
                onCommit?(title)
            }
        }
    }

}

#Preview {
    @Previewable @State var title = "Summer Trip"
    EditableTitleView(title: $title, image: Image(systemName: "photo.stack"), statusImage: Image(systemName: "checkmark.seal.fill"))
        .padding()
}
