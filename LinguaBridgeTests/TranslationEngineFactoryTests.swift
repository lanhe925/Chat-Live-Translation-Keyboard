import XCTest
@testable import LinguaBridge

final class TranslationEngineFactoryTests: XCTestCase {
    func testFreeTierUsesNativeEngine() throws {
        let mockNative = MockTranslationEngine()
        let engine = try TranslationEngineFactory.makeEngine(
            for: .free,
            nativeEngineProvider: { mockNative }
        )
        XCTAssertTrue(engine is MockTranslationEngine)
    }

    func testFreeTierThrowsWhenNativeUnavailable() {
        XCTAssertThrowsError(try TranslationEngineFactory.makeEngine(
            for: .free,
            nativeEngineProvider: { nil }
        )) { error in
            XCTAssertEqual(error as? TranslationError, .unsupportedTier)
        }
    }

    func testAIPremiumUsesProvidedEngine() throws {
        let mockAI = MockTranslationEngine()
        let engine = try TranslationEngineFactory.makeEngine(
            for: .aiPremium,
            aiPaidEngine: mockAI
        )
        XCTAssertTrue(engine is MockTranslationEngine)
    }

    func testBYOKUsesProvidedEngine() throws {
        let mockBYOK = MockTranslationEngine()
        let engine = try TranslationEngineFactory.makeEngine(
            for: .byok,
            byokEngine: mockBYOK
        )
        XCTAssertTrue(engine is MockTranslationEngine)
    }
}

extension TranslationError: Equatable {
    public static func == (lhs: TranslationError, rhs: TranslationError) -> Bool {
        lhs.localizedDescription == rhs.localizedDescription
    }
}
