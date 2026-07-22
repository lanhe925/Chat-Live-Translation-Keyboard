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
    }
}
