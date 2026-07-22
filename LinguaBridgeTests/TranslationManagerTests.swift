import XCTest
@testable import LinguaBridge

final class TranslationManagerTests: XCTestCase {
    private var defaults: UserDefaults!
    private var settings: SettingsManager!
    private var mockEngine: MockTranslationEngine!

    override func setUp() {
        super.setUp()
        let suiteName = "test.linguabridge.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)!
        settings = SettingsManager(defaults: defaults)
        mockEngine = MockTranslationEngine()
        settings.nativeLanguageCode = "en"
        settings.targetLanguageCode = "es"
        settings.translationTier = .byok
    }

    func testTranslateOutgoingPassesCorrectLanguages() async throws {
        let manager = TranslationManager(
            settings: settings,
            byokEngine: mockEngine,
            aiPaidEngine: mockEngine,
            nativeEngineProvider: { self.mockEngine }
        )

        mockEngine.resultToReturn = "Hola"
        let result = try await manager.translateOutgoing("Hello", tone: .formal, relationship: .client)

        XCTAssertEqual(result, "Hola")
        XCTAssertEqual(mockEngine.lastRequest?.sourceLanguageCode, "en")
        XCTAssertEqual(mockEngine.lastRequest?.targetLanguageCode, "es")
        XCTAssertEqual(mockEngine.lastRequest?.tone, .formal)
        XCTAssertEqual(mockEngine.lastRequest?.relationship, .client)
    }

    func testTranslateIncomingReversesLanguageDirection() async throws {
        let manager = TranslationManager(
            settings: settings,
            byokEngine: mockEngine,
            aiPaidEngine: mockEngine,
            nativeEngineProvider: { self.mockEngine }
        )

        _ = try await manager.translateIncoming("Bonjour")

        XCTAssertEqual(mockEngine.lastRequest?.sourceLanguageCode, "es")
        XCTAssertEqual(mockEngine.lastRequest?.targetLanguageCode, "en")
    }

    func testSameLanguageThrows() async {
        settings.nativeLanguageCode = "en"
        settings.targetLanguageCode = "en"

        let manager = TranslationManager(
            settings: settings,
            byokEngine: mockEngine,
            aiPaidEngine: mockEngine,
            nativeEngineProvider: { self.mockEngine }
        )

        do {
            _ = try await manager.translateOutgoing("Hello")
            XCTFail("Expected error")
        } catch {
            XCTAssertTrue(error.localizedDescription.contains("must differ"))
        }
    }
}
