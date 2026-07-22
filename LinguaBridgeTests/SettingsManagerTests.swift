import XCTest
@testable import LinguaBridge

final class SettingsManagerTests: XCTestCase {
    private var suiteName: String!
    private var defaults: UserDefaults!
    private var settings: SettingsManager!

    override func setUp() {
        super.setUp()
        suiteName = "test.linguabridge.\(UUID().uuidString)"
        defaults = UserDefaults(suiteName: suiteName)!
        settings = SettingsManager(defaults: defaults)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        super.tearDown()
    }

    func testDefaultLanguages() {
        XCTAssertEqual(settings.nativeLanguageCode, "en")
        XCTAssertEqual(settings.targetLanguageCode, "es")
    }

    func testSwapLanguages() {
        settings.nativeLanguageCode = "en"
        settings.targetLanguageCode = "ja"
        settings.swapLanguages()
        XCTAssertEqual(settings.nativeLanguageCode, "ja")
        XCTAssertEqual(settings.targetLanguageCode, "en")
    }

    func testLanguagesAreSame() {
        settings.nativeLanguageCode = "fr"
        settings.targetLanguageCode = "fr"
        XCTAssertTrue(settings.languagesAreSame)

        settings.targetLanguageCode = "de"
        XCTAssertFalse(settings.languagesAreSame)
    }

    func testEffectiveTierDowngradesInactivePremium() {
        settings.translationTier = .aiPremium
        settings.isPremiumSubscribed = false
        XCTAssertEqual(settings.effectiveTier, .free)

        settings.isPremiumSubscribed = true
        XCTAssertEqual(settings.effectiveTier, .aiPremium)
    }

    func testBackendURLDefaultsToLocalProxy() {
        XCTAssertEqual(settings.backendURL, AppGroupConstants.defaultBackendURL)
    }

    func testResetMonthlyTokenUsage() {
        settings.monthlyTokensUsed = 42_000
        settings.resetMonthlyTokenUsage()
        XCTAssertEqual(settings.monthlyTokensUsed, 0)
    }
}
