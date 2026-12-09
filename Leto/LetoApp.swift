import SwiftUI

@main
struct LetoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(entries: Entry.sampleData)
        }
    }
}
