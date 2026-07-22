import Foundation

/// Factory that routes translation requests to the correct engine based on user settings.
final class TranslationManager {
    static let shared = TranslationManager()

    private let settings = SettingsManager.shared
    private let byokEngine = BYOKTranslationEngine()
    private let aiPaidEngine = AIPaidTranslationEngine()

    private init() {}

    func translate(
        text: String,
        sourceLanguageCode: String,
        targetLanguageCode: String,
        tone: TranslationTone? = nil,
        relationship: TranslationRelationship? = nil
    ) async throws -> String {
        let request = TranslationRequest(
            text: text,
            sourceLanguageCode: sourceLanguageCode,
            targetLanguageCode: targetLanguageCode,
            tone: tone ?? settings.defaultTone,
            relationship: relationship ?? settings.defaultRelationship
        )

        let engine = try engine(for: settings.effectiveTier)
        return try await engine.translate(request)
    }

  /// Translates incoming clipboard text into the user's native language.
    func translateIncoming(_ text: String) async throws -> String {
        try await translate(
            text: text,
            sourceLanguageCode: settings.targetLanguageCode,
            targetLanguageCode: settings.nativeLanguageCode
        )
    }

  /// Translates outgoing typed text into the target foreign language.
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

    private func engine(for tier: TranslationTier) throws -> TranslationService {
        switch tier {
        case .free:
            if #available(iOS 17.4, *) {
                return NativeTranslationEngine()
            }
            throw TranslationError.unsupportedTier
        case .aiPremium:
            return aiPaidEngine
        case .byok:
            return byokEngine
        }
    }
}
