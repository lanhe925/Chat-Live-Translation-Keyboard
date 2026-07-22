import XCTest
@testable import LinguaBridge

final class TranslationHistoryStoreTests: XCTestCase {
    private var tempURL: URL!
    private var store: TranslationHistoryStore!

    override func setUp() {
        super.setUp()
        tempURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("history-test-\(UUID().uuidString).json")
        store = TranslationHistoryStore(fileURL: tempURL)
    }

    override func tearDown() {
        try? FileManager.default.removeItem(at: tempURL)
        super.tearDown()
    }

    func testAddLoadAndDelete() {
        store.add(
            originalText: "Hello",
            translatedText: "Hola",
            sourceLanguageCode: "en",
            targetLanguageCode: "es",
            direction: .outgoing,
            tier: .free
        )

        var entries = store.loadEntries()
        XCTAssertEqual(entries.count, 1)
        XCTAssertEqual(entries.first?.translatedText, "Hola")

        store.delete(id: entries[0].id)
        entries = store.loadEntries()
        XCTAssertTrue(entries.isEmpty)
    }

    func testClearAll() {
        store.add(
            originalText: "A",
            translatedText: "B",
            sourceLanguageCode: "en",
            targetLanguageCode: "fr",
            direction: .incoming,
            tier: .byok
        )
        store.clearAll()
        XCTAssertTrue(store.loadEntries().isEmpty)
    }

    func testMaxEntriesTrimming() {
        let smallStore = TranslationHistoryStore(fileURL: tempURL)
        for i in 0..<105 {
            smallStore.add(
                originalText: "text \(i)",
                translatedText: "translated \(i)",
                sourceLanguageCode: "en",
                targetLanguageCode: "es",
                direction: .outgoing,
                tier: .free
            )
        }
        XCTAssertEqual(smallStore.loadEntries().count, 100)
    }
}
