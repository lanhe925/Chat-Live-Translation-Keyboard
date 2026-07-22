import Foundation

/// Shared constants for App Group communication between the main app and keyboard extension.
enum AppGroupConstants {
    /// App Group identifier — must match entitlements on both targets and be registered in Apple Developer portal.
    static let identifier = "group.com.linguabridge.shared"

    /// UserDefaults suite used to share settings between app and keyboard extension.
    static var sharedDefaults: UserDefaults? {
        UserDefaults(suiteName: identifier)
    }

    // MARK: - UserDefaults Keys (used starting in Step 2)

    enum Keys {
        static let nativeLanguageCode = "nativeLanguageCode"
        static let targetLanguageCode = "targetLanguageCode"
        static let translationTier = "translationTier"
        static let defaultTone = "defaultTone"
        static let defaultRelationship = "defaultRelationship"
        static let byokProvider = "byokProvider"
        static let isPremiumSubscribed = "isPremiumSubscribed"
        static let subscriptionAuthToken = "subscriptionAuthToken"
        static let monthlyTokensUsed = "monthlyTokensUsed"
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
        static let backendURL = "backendURL"
        static let hasAcceptedTerms = "hasAcceptedTerms"
    }

    static let defaultBackendURL = "http://127.0.0.1:3000/translate"
}
