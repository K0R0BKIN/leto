import SwiftUI

struct EditorView: View {
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isEditorFocused: Bool
    @State private var text = ""
    @State private var showDiscardConfirmation = false

    let onSave: (String) -> Void

    var body: some View {
        NavigationStack {
            TextEditor(text: $text)
                .focused($isEditorFocused)
                .padding()
                .onAppear {
                    isEditorFocused = true
                }
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(role: .cancel) {
                            if text.isEmpty {
                                dismiss()
                            } else {
                                showDiscardConfirmation = true
                            }
                        }
                        .confirmationDialog(
                            "Discard Entry",
                            isPresented: $showDiscardConfirmation
                        ) {
                            Button("Discard Entry", role: .destructive) {
                                dismiss()
                            }
                        }
                    }

                    ToolbarItem(placement: .confirmationAction) {
                        Button(role: .confirm) {
                            onSave(text)
                            dismiss()
                        }
                        .disabled(text.isEmpty)
                    }
                }
        }
        .interactiveDismissDisabled(!text.isEmpty)
    }
}

#Preview {
    EditorView { _ in }
}
