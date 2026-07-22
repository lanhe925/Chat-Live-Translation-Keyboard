import Foundation

/// Shared constants used by the main app and keyboard extension.
enum AppConstants {
    /// App Group identifier for sharing settings between the main app and keyboard extension.
    static let appGroupIdentifier = "group.com.yourdomain.lingua"

    /// Main app bundle identifier.
    static let mainAppBundleIdentifier = "com.yourdomain.lingua"

    /// Keyboard extension bundle identifier.
    static let keyboardExtensionBundleIdentifier = "com.yourdomain.lingua.keyboard"

    /// UserDefaults suite backed by the App Group container.
    static var sharedDefaults: UserDefaults {
        guard let defaults = UserDefaults(suiteName: appGroupIdentifier) else {
            fatalError("App Group UserDefaults suite is unavailable. Verify App Group entitlements.")
        }
        return defaults
    }
}
