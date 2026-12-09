import SwiftUI

struct ContentView: View {
    let entries: [Entry]

    var body: some View {
        List(entries) { entry in
            Text(entry.text)
        }
    }
}

#Preview {
    ContentView(entries: Entry.sampleData)
}
