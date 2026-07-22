/// Shared constants for App Group communication between the main app and keyboard extension.
enum AppGroupConstants {
    /// App Group identifier — must match entitlements on both targets.
    static let suiteName = "group.com.linguabridge.lingua"

    /// UserDefaults keys (populated in Step 2).
    enum Keys {
        static let nativeLanguage = "nativeLanguage"
        static let targetLanguage = "targetLanguage"
        static let translationTier = "translationTier"
        static let defaultTone = "defaultTone"
        static let defaultRelationship = "defaultRelationship"
    }
}
