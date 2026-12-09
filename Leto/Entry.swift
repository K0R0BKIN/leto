import Foundation

struct Entry: Identifiable {
    let id: UUID
    var text: String
    let createdAt: Date
}

extension Entry {
    static let sampleData: [Entry] = [
        Entry(
            id: UUID(),
            text: "Started working on Leto today.",
            createdAt: .now
        ),
        Entry(
            id: UUID(),
            text: "Went for a walk this morning.",
            createdAt: .now
        ),
    ]
}
