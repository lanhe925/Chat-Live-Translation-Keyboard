import Foundation

/// Factory that routes translation requests to the correct engine based on user settings.
final class TranslationManager {
    static let shared = TranslationManager()

    private let settings: SettingsManager
    private let byokEngine: TranslationService
    private let aiPaidEngine: TranslationService
    private let nativeEngineProvider: () -> TranslationService?

    init(
        settings: SettingsManager = .shared,
        byokEngine: TranslationService = BYOKTranslationEngine(),
        aiPaidEngine: TranslationService = AIPaidTranslationEngine(),
        nativeEngineProvider: @escaping () -> TranslationService? = {
            if #available(iOS 17.4, *) {
                return NativeTranslationEngine()
            }
            return nil
        }
    ) {
        self.settings = settings
        self.byokEngine = byokEngine
        self.aiPaidEngine = aiPaidEngine
        self.nativeEngineProvider = nativeEngineProvider
    }

    func translate(
        text: String,
        sourceLanguageCode: String,
        targetLanguageCode: String,
        tone: TranslationTone? = nil,
        relationship: TranslationRelationship? = nil
    ) async throws -> String {
        guard sourceLanguageCode != targetLanguageCode else {
            throw TranslationError.networkError("Source and target languages must differ.")
        }

        let request = TranslationRequest(
            text: text,
            sourceLanguageCode: sourceLanguageCode,
            targetLanguageCode: targetLanguageCode,
            tone: tone ?? settings.defaultTone,
            relationship: relationship ?? settings.defaultRelationship
        )

        let engine = try TranslationEngineFactory.makeEngine(
            for: settings.effectiveTier,
            byokEngine: byokEngine,
            aiPaidEngine: aiPaidEngine,
            nativeEngineProvider: nativeEngineProvider
        )
        return try await engine.translate(request)
    }

    func translateIncoming(_ text: String) async throws -> String {
        try await translate(
            text: text,
            sourceLanguageCode: settings.targetLanguageCode,
            targetLanguageCode: settings.nativeLanguageCode
        )
    }

    func translateOutgoing(
        _ text: String,
        tone: TranslationTone? = nil,
        relationship: TranslationRelationship? = nil
    ) async throws -> String {
        try await translate(
            text: text,
            sourceLanguageCode: settings.nativeLanguageCode,
            targetLanguageCode: settings.targetLanguageCode,
            tone: tone,
            relationship: relationship
        )
    }
}
