import Foundation

/// The root searches that ran something, newest first, for ↑ to bring back into the launcher.
@MainActor
@Observable
final class LauncherSearchHistory {
    nonisolated static let limit = 50

    private let fileURL: URL

    private(set) var searches: [String]

    /// The in-flight persist, awaited by the next one so a burst can't land out of order.
    @ObservationIgnored private var writeTask: Task<Void, Never>?

    init(fileURL: URL) {
        self.fileURL = fileURL
        searches = (try? Data(contentsOf: fileURL))
            .flatMap { try? JSONDecoder().decode([String].self, from: $0) }
            .map { Array($0.prefix(Self.limit)) } ?? []
    }

    var isEmpty: Bool { searches.isEmpty }

    func record(_ query: String) {
        let search = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !search.isEmpty, searches.first != search else { return }
        searches.removeAll { $0 == search }
        searches.insert(search, at: 0)
        searches = Array(searches.prefix(Self.limit))
        persist()
    }

    func clear() {
        guard !searches.isEmpty else { return }
        searches = []
        persist()
    }

    /// Awaits the pending persist. The launcher never needs it; reading the file back does.
    func flush() async {
        await writeTask?.value
    }

    private func persist() {
        // Off-main: this lands on ↵, in front of the action. Chained, so writes stay ordered.
        let snapshot = searches
        let fileURL = fileURL
        let previous = writeTask
        writeTask = Task.detached(priority: .utility) {
            await previous?.value
            guard let data = try? JSONEncoder().encode(snapshot) else { return }
            try? data.write(to: fileURL, options: .atomic)
        }
    }
}
