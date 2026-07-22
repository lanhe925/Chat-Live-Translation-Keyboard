import XCTest
@testable import LinguaBridge

final class TranslationPromptBuilderTests: XCTestCase {
    func testSystemPromptIncludesLanguagesToneAndRelationship() {
        let prompt = TranslationPromptBuilder.systemPrompt(
            from: "en",
            to: "es",
            tone: .formal,
            relationship: .client
        )

        XCTAssertTrue(prompt.contains("English"))
        XCTAssertTrue(prompt.contains("Spanish"))
        XCTAssertTrue(prompt.contains("formal and professional"))
        XCTAssertTrue(prompt.contains("business client"))
        XCTAssertTrue(prompt.contains("Output ONLY the translated text"))
    }

    func testFlirtyPartnerPrompt() {
        let prompt = TranslationPromptBuilder.systemPrompt(
            from: "fr",
            to: "de",
            tone: .flirty,
            relationship: .partner
        )

        XCTAssertTrue(prompt.contains("French"))
        XCTAssertTrue(prompt.contains("German"))
        XCTAssertTrue(prompt.contains("playful and flirty"))
        XCTAssertTrue(prompt.contains("romantic partners"))
    }
}
