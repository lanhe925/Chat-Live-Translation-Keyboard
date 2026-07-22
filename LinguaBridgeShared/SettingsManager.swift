import Foundation

/// Reads and writes shared settings via App Group UserDefaults.
final class SettingsManager {
    static let shared = SettingsManager()

    private let defaults: UserDefaults?

    init(defaults: UserDefaults? = AppGroupConstants.sharedDefaults) {
        self.defaults = defaults
    }

    // MARK: - Languages

    var nativeLanguageCode: String {
        get { defaults?.string(forKey: AppGroupConstants.Keys.nativeLanguageCode) ?? "en" }
        set { defaults?.set(newValue, forKey: AppGroupConstants.Keys.nativeLanguageCode) }
    }

    var targetLanguageCode: String {
        get { defaults?.string(forKey: AppGroupConstants.Keys.targetLanguageCode) ?? "es" }
        set { defaults?.set(newValue, forKey: AppGroupConstants.Keys.targetLanguageCode) }
    }

    // MARK: - Tier

    var translationTier: TranslationTier {
        get {
            guard let raw = defaults?.string(forKey: AppGroupConstants.Keys.translationTier),
                  let tier = TranslationTier(rawValue: raw) else {
                return .free
            }
            return tier
        }
        set { defaults?.set(newValue.rawValue, forKey: AppGroupConstants.Keys.translationTier) }
    }

    // MARK: - Tone & Relationship

    var defaultTone: TranslationTone {
        get {
            guard let raw = defaults?.string(forKey: AppGroupConstants.Keys.defaultTone),
                  let tone = TranslationTone(rawValue: raw) else {
                return .casual
            }
            return tone
        }
        set { defaults?.set(newValue.rawValue, forKey: AppGroupConstants.Keys.defaultTone) }
    }

    var defaultRelationship: TranslationRelationship {
        get {
            guard let raw = defaults?.string(forKey: AppGroupConstants.Keys.defaultRelationship),
                  let relationship = TranslationRelationship(rawValue: raw) else {
                return .friend
            }
            return relationship
        }
        set { defaults?.set(newValue.rawValue, forKey: AppGroupConstants.Keys.defaultRelationship) }
    }

    // MARK: - BYOK

    var byokProvider: BYOKProvider {
        get {
            guard let raw = defaults?.string(forKey: AppGroupConstants.Keys.byokProvider),
                  let provider = BYOKProvider(rawValue: raw) else {
                return .openAI
            }
            return provider
        }
        set { defaults?.set(newValue.rawValue, forKey: AppGroupConstants.Keys.byokProvider) }
    }

    // MARK: - Subscription

    var isPremiumSubscribed: Bool {
        get { defaults?.bool(forKey: AppGroupConstants.Keys.isPremiumSubscribed) ?? false }
        set { defaults?.set(newValue, forKey: AppGroupConstants.Keys.isPremiumSubscribed) }
    }

    var subscriptionAuthToken: String? {
        get { defaults?.string(forKey: AppGroupConstants.Keys.subscriptionAuthToken) }
        set { defaults?.set(newValue, forKey: AppGroupConstants.Keys.subscriptionAuthToken) }
    }

    var monthlyTokensUsed: Int {
        get { defaults?.integer(forKey: AppGroupConstants.Keys.monthlyTokensUsed) }
        set { defaults?.set(newValue, forKey: AppGroupConstants.Keys.monthlyTokensUsed) }
    }

    // MARK: - Onboarding

    var hasCompletedOnboarding: Bool {
        get { defaults?.bool(forKey: AppGroupConstants.Keys.hasCompletedOnboarding) }
        set { defaults?.set(newValue, forKey: AppGroupConstants.Keys.hasCompletedOnboarding) }
    }

    var backendURL: String {
        get {
            defaults?.string(forKey: AppGroupConstants.Keys.backendURL)
                ?? AppGroupConstants.defaultBackendURL
        }
        set { defaults?.set(newValue, forKey: AppGroupConstants.Keys.backendURL) }
    }

    var hasAcceptedTerms: Bool {
        get { defaults?.bool(forKey: AppGroupConstants.Keys.hasAcceptedTerms) ?? false }
        set { defaults?.set(newValue, forKey: AppGroupConstants.Keys.hasAcceptedTerms) }
    }

    var languagesAreSame: Bool {
        nativeLanguageCode == targetLanguageCode
    }

    func swapLanguages() {
        let native = nativeLanguageCode
        nativeLanguageCode = targetLanguageCode
        targetLanguageCode = native
    }

    /// Resets the monthly token counter (call on billing cycle renewal).
    func resetMonthlyTokenUsage() {
        monthlyTokensUsed = 0
    }
    var effectiveTier: TranslationTier {
        switch translationTier {
        case .aiPremium:
            return isPremiumSubscribed ? .aiPremium : .free
        case .free, .byok:
            return translationTier
        }
    }
}
