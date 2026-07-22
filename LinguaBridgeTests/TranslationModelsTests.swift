import XCTest
@testable import LinguaBridge

final class TranslationModelsTests: XCTestCase {
    func testTierSupportsToneOnlyForPaidTiers() {
        XCTAssertFalse(TranslationTier.free.supportsToneAndRelationship)
        XCTAssertTrue(TranslationTier.aiPremium.supportsToneAndRelationship)
        XCTAssertTrue(TranslationTier.byok.supportsToneAndRelationship)
    }

    func testBYOKProviderURLs() {
        XCTAssertTrue(BYOKProvider.openAI.chatCompletionsURL.absoluteString.contains("openai.com"))
        XCTAssertTrue(BYOKProvider.anthropic.chatCompletionsURL.absoluteString.contains("anthropic.com"))
        XCTAssertTrue(BYOKProvider.deepSeek.chatCompletionsURL.absoluteString.contains("deepseek.com"))
    }

    func testLanguageOptionNamed() {
        XCTAssertEqual(LanguageOption.named("ja"), "Japanese")
        XCTAssertEqual(LanguageOption.named("xx"), "XX")
    }
}
