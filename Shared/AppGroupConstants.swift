import Foundation

/// Shared constants for App Group communication between the main app and keyboard extension.
enum AppGroupConstants {
    static let appGroupIdentifier = "group.com.linguabridge.lingua"
    static let bundleIdentifier = "com.linguabridge.app"
    static let keyboardBundleIdentifier = "com.linguabridge.app.keyboard"

    /// UserDefaults keys shared via App Group container.
    enum SettingsKey {
        static let nativeLanguageCode = "nativeLanguageCode"
        static let targetLanguageCode = "targetLanguageCode"
        static let translationTier = "translationTier"
        static let defaultTone = "defaultTone"
        static let defaultRelationship = "defaultRelationship"
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
    }
}
