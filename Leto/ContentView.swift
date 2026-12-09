import SwiftUI

struct ContentView: View {
    @Binding var entries: [Entry]
    @State private var isEditorPresented = false

    var body: some View {
        NavigationStack {
            List(entries) { entry in
                Text(entry.text)
            }
            .toolbar {
                ToolbarSpacer(.flexible, placement: .bottomBar)

                ToolbarItem(placement: .bottomBar) {
                    Button("Add Entry", systemImage: "plus") {
                        isEditorPresented = true
                    }
                    .buttonStyle(.glassProminent)
                }
            }
            .sheet(isPresented: $isEditorPresented) {
                EditorView { text in
                    entries.insert(
                        Entry(
                            id: UUID(),
                            text: text,
                            createdAt: .now
                        ),
                        at: 0
                    )
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var entries = Entry.sampleData

    ContentView(entries: $entries)
}
