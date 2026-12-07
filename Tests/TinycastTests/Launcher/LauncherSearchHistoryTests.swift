import Foundation
import Testing

@testable import Tinycast

@MainActor
struct LauncherSearchHistoryTests {
    private let scratch: ScratchDirectory
    private let file: URL

    init() throws {
        scratch = try ScratchDirectory("search-history")
        file = scratch.url.appending(path: "launcher-search-history.json")
    }

    @Test func aRepeatedSearchMovesToTheFrontInsteadOfStackingTwice() {
        let history = LauncherSearchHistory(fileURL: file)
        history.record("5 km in mi")
        history.record(" saf ")
        history.record("5 km in mi")
        history.record("  ")
        #expect(history.searches == ["5 km in mi", "saf"])
    }

    @Test func onlyTheNewestSearchesAreKept() {
        let history = LauncherSearchHistory(fileURL: file)
        for number in 0...LauncherSearchHistory.limit { history.record("\(number) + 1") }
        #expect(history.searches.count == LauncherSearchHistory.limit)
        #expect(history.searches.first == "\(LauncherSearchHistory.limit) + 1")
        #expect(!history.searches.contains("0 + 1"))
    }

    @Test func theHistorySurvivesARelaunchUntilItIsCleared() async {
        let history = LauncherSearchHistory(fileURL: file)
        history.record("120 usd to eur")
        await history.flush()
        #expect(LauncherSearchHistory(fileURL: file).searches == ["120 usd to eur"])

        history.clear()
        await history.flush()
        #expect(LauncherSearchHistory(fileURL: file).isEmpty)
    }
}
