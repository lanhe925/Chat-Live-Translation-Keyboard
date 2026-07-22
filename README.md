# LinguaBridge iOS

A custom iOS keyboard extension for seamless cross-language communication. Translate incoming copied messages and outgoing typed text with on-device, subscription, or BYOK translation tiers.

## Project Structure

```
LinguaBridge.xcodeproj/     # Xcode project (open this file)
LinguaBridge/                 # Main SwiftUI app (settings, onboarding, subscriptions)
LinguaBridgeKeyboard/         # Custom Keyboard Extension (UIInputViewController)
LinguaBridgeShared/           # Shared code (App Group constants, settings — Step 2+)
```

## Requirements

- Xcode 15.4+
- iOS 17.4+ (Apple Translation framework)
- Apple Developer account (for App Groups and keyboard extension signing)

## Step 1: Project & Target Setup (Complete)

### Targets

| Target | Bundle ID | Purpose |
|--------|-----------|---------|
| **LinguaBridge** | `com.linguabridge.ios` | Main SwiftUI app |
| **LinguaBridgeKeyboard** | `com.linguabridge.ios.keyboard` | Custom Keyboard Extension |

### App Group

Both targets share settings via:

- **App Group ID:** `group.com.linguabridge.shared`
- **Entitlements:** `LinguaBridge.entitlements`, `LinguaBridgeKeyboard.entitlements`

### Keyboard Extension Configuration

- `RequestsOpenAccess` = **true** (required for clipboard access)
- Embedded in the main app via "Embed Foundation Extensions" build phase

## Getting Started

1. Open `LinguaBridge.xcodeproj` in Xcode.
2. Select your **Development Team** for both targets (Signing & Capabilities).
3. Register the App Group `group.com.linguabridge.shared` in [Apple Developer Portal](https://developer.apple.com/account/resources/identifiers/list/applicationGroup) and enable it on both targets.
4. Build and run the **LinguaBridge** scheme on a device or simulator.
5. Enable the keyboard: **Settings → General → Keyboard → Keyboards → Add New Keyboard → LinguaBridge**, then enable **Allow Full Access**.

## Implementation Roadmap

- [x] **Step 1:** Project & target setup, App Group
- [ ] **Step 2:** SettingsManager, KeychainHelper
- [ ] **Step 3:** TranslationManager (Free, AI Premium, BYOK engines)
- [ ] **Step 4:** Keyboard UI (clipboard, QWERTY, translate & insert)
- [ ] **Step 5:** Main app UI, StoreKit 2, onboarding

## License

Proprietary — All rights reserved.
