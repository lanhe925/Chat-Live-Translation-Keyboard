import Foundation

enum TranslationEngineFactory {
    static func makeEngine(
        for tier: TranslationTier,
        byokEngine: TranslationService = BYOKTranslationEngine(),
        aiPaidEngine: TranslationService = AIPaidTranslationEngine(),
        nativeEngineProvider: () -> TranslationService? = {
            if #available(iOS 17.4, *) {
                return NativeTranslationEngine()
            }
            return nil
        }
    ) throws -> TranslationService {
        switch tier {
        case .free:
            guard let native = nativeEngineProvider() else {
                throw TranslationError.unsupportedTier
            }
            return native
        case .aiPremium:
            return aiPaidEngine
        case .byok:
            return byokEngine
        }
    }
}
