import Foundation
import Combine

@MainActor
final class SessionLogger: ObservableObject {
    static let shared = SessionLogger()

    struct Entry: Identifiable {
        let id = UUID()
        let timestamp: Date
        let message: String
    }

    @Published private(set) var entries: [Entry] = []

    func log(_ message: String) {
        entries.append(Entry(timestamp: Date(), message: message))
        if entries.count > 250 {
            entries.removeFirst(entries.count - 250)
        }
    }

    func clear() {
        entries.removeAll()
    }
}
