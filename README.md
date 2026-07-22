# LinguaBridge iOS

A custom iOS keyboard extension that translates incoming clipboard messages and outgoing typed messages across languages.

## Project Structure

```
LinguaBridge/                  # Main SwiftUI app (settings, onboarding, subscriptions)
LinguaBridgeKeyboard/          # Custom Keyboard Extension (UIInputViewController)
Shared/                        # Code shared between app and extension via App Group
LinguaBridge.xcodeproj/        # Xcode project
```

## Targets

| Target | Bundle ID | Purpose |
|--------|-----------|---------|
| **LinguaBridge** | `com.linguabridge.app` | Main app — settings, onboarding, StoreKit |
| **LinguaBridgeKeyboard** | `com.linguabridge.app.keyboard` | Custom keyboard extension |

## App Group

Both targets share settings via App Group: **`group.com.linguabridge.lingua`**

## Requirements

- Xcode 15.4+
- iOS 17.4+ (required for Apple's native `Translation` framework)
- Swift 5.10+

## Getting Started

1. Open `LinguaBridge.xcodeproj` in Xcode.
2. Select your **Development Team** for both targets (Signing & Capabilities).
3. Enable the **App Groups** capability on both targets with `group.com.linguabridge.lingua`.
4. Build and run the **LinguaBridge** scheme on a physical device or simulator.
5. On device: **Settings → General → Keyboard → Keyboards → Add New Keyboard → LinguaBridge Keyboard**.
6. Enable **Allow Full Access** (required for clipboard and network translation).

## Implementation Progress

- [x] **Step 1:** Project & target setup, App Group configuration
- [ ] **Step 2:** Core data & settings (`SettingsManager`, `KeychainHelper`)
- [ ] **Step 3:** Translation services (`TranslationManager`, tier engines)
- [ ] **Step 4:** Keyboard UI (`KeyboardViewController`)
- [ ] **Step 5:** Main app UI, onboarding, StoreKit monetization
