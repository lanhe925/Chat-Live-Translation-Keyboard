# LinguaBridge iOS

Custom keyboard translator for iOS with on-device, subscription, and BYOK translation tiers.

## Project Structure

```text
LinguaBridge/
├── LinguaBridge.xcodeproj/     # Xcode project (main app + keyboard extension)
├── LinguaBridge/               # Main SwiftUI app (settings, onboarding, subscriptions)
├── LinguaBridgeKeyboard/       # Custom Keyboard Extension (UIInputViewController)
└── Shared/                     # Code shared between app and extension via App Group
```

## Targets

| Target | Bundle ID | Purpose |
|--------|-----------|---------|
| **LinguaBridge** | `com.yourdomain.lingua` | Main SwiftUI control panel |
| **LinguaBridgeKeyboard** | `com.yourdomain.lingua.keyboard` | Custom keyboard extension |

## App Group

Both targets share settings through:

- **App Group ID:** `group.com.yourdomain.lingua`
- **Entitlements:** `LinguaBridge.entitlements` and `LinguaBridgeKeyboard.entitlements`

## Requirements

- Xcode 15.4+
- iOS 17.4+ (required for Apple's native `Translation` framework)
- Swift 5.10+

## Getting Started (Step 1)

1. Open `LinguaBridge.xcodeproj` in Xcode on macOS.
2. Select your **Development Team** in Signing & Capabilities for both targets.
3. In the Apple Developer portal, register the App Group `group.com.yourdomain.lingua` and assign it to both App IDs.
4. Replace `com.yourdomain.lingua` with your real bundle identifier if needed.
5. Build and run the **LinguaBridge** scheme on a device or simulator.
6. Enable the keyboard: **Settings → General → Keyboard → Keyboards → Add New Keyboard → LinguaBridge**.
7. Enable **Allow Full Access** (required for clipboard and network translation).

## Implementation Progress

- [x] **Step 1:** Project & target setup (app + keyboard extension + App Group)
- [ ] **Step 2:** Core data & settings (`SettingsManager`, `KeychainHelper`)
- [ ] **Step 3:** Translation services (`TranslationManager`, tier engines)
- [ ] **Step 4:** Keyboard UI (clipboard, tone controls, translate & insert)
- [ ] **Step 5:** Main app UI & monetization (onboarding, StoreKit 2, BYOK)

## Keyboard Extension Notes

- `RequestsOpenAccess` is set to `true` in the keyboard extension `Info.plist` (required for clipboard and API access).
- The keyboard extension has a **40 MB RAM limit** — keep UI and dependencies lightweight.
