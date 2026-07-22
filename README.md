# LinguaBridge iOS

A custom iOS keyboard extension for seamless cross-language communication.

## Project Structure

```
LinguaBridge/
├── LinguaBridge.xcodeproj/     # Xcode project (2 targets)
├── LinguaBridge/               # Main SwiftUI app (settings, onboarding, subscriptions)
├── LinguaBridgeKeyboard/     # Custom Keyboard Extension
└── Shared/                     # Code shared via App Group
```

## Targets

| Target | Bundle ID | Purpose |
|--------|-----------|---------|
| **LinguaBridge** | `com.linguabridge.app` | Main app — settings, onboarding, StoreKit |
| **LinguaBridgeKeyboard** | `com.linguabridge.app.keyboard` | Custom keyboard extension |

## App Group

Both targets share settings via:

- **App Group ID:** `group.com.linguabridge.lingua`
- **Shared code:** `Shared/AppGroupConstants.swift`

## Requirements

- Xcode 15.4+
- iOS 17.4+ (required for Apple's native `Translation` framework)
- Swift 5.10+

## Getting Started (macOS)

1. Open `LinguaBridge.xcodeproj` in Xcode.
2. Select your **Development Team** for both targets (Signing & Capabilities).
3. In the Apple Developer portal, create an App Group identifier: `group.com.linguabridge.lingua`.
4. Enable the App Group capability on both targets (already configured in entitlements).
5. Build and run on a physical device (keyboard extensions require a real device).
6. On the device: **Settings → General → Keyboard → Keyboards → Add New Keyboard → LinguaBridge**.
7. Enable **Allow Full Access** (required for clipboard and network translation).

## Implementation Progress

- [x] **Step 1:** Project & target setup, App Group, entitlements
- [ ] **Step 2:** Core data & settings (`SettingsManager`, `KeychainHelper`)
- [ ] **Step 3:** Translation services (`TranslationManager`, tier engines)
- [ ] **Step 4:** Keyboard UI (clipboard, QWERTY, translate & insert)
- [ ] **Step 5:** Main app UI, onboarding, StoreKit 2 monetization

## Keyboard Extension Notes

- `RequestsOpenAccess` is set to `true` in the keyboard extension Info.plist (required for clipboard and API calls).
- The extension is designed to stay under the 40 MB RAM limit imposed by iOS.
