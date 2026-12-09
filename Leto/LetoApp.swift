import SwiftUI

@main
struct LetoApp: App {
    @State private var entries = Entry.sampleData

    var body: some Scene {
        WindowGroup {
            ContentView(entries: $entries)
        }
    }
}
