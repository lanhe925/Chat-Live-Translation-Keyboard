# LinguaBridge iOS

A custom iOS keyboard extension for seamless cross-language communication. Translate incoming copied messages and outgoing typed text with on-device, subscription, or BYOK translation tiers.

## Project Structure

```
LinguaBridge.xcodeproj/
LinguaBridge/                 # Main SwiftUI app
  Services/                   # SubscriptionManager (StoreKit 2)
  Views/                      # Onboarding, Settings, Subscription UI
  Products.storekit           # Local StoreKit testing config
LinguaBridgeKeyboard/         # Custom Keyboard Extension (UIKit, <40 MB RAM)
LinguaBridgeShared/           # Shared settings, keychain, translation engines
```

## Requirements

- Xcode 15.4+
- iOS 17.4+ (Apple Translation framework)
- Apple Developer account (App Groups, Keychain Access Groups, keyboard extension)

## Translation Tiers

| Tier | Engine | Features |
|------|--------|----------|
| **Free** | Apple `Translation` framework | On-device, offline, straight translation |
| **AI Premium** | Backend proxy (`api.yourdomain.com`) | Tone, relationship context, 500K tokens/mo |
| **BYOK** | Direct OpenAI / Anthropic / DeepSeek | User's API key in Keychain, full AI features |

## Getting Started

1. Open `LinguaBridge.xcodeproj` in Xcode.
2. Set your **Development Team** on both targets.
3. Register capabilities in Apple Developer Portal:
   - App Group: `group.com.linguabridge.shared`
   - Keychain Access Group: `com.linguabridge.ios.shared`
4. Select the **LinguaBridge** scheme → Edit Scheme → Options → StoreKit Configuration → `Products.storekit`.
5. Build and run on a **physical device** (keyboard extensions work best on device).
6. Enable keyboard: **Settings → General → Keyboard → Keyboards → LinguaBridge → Allow Full Access**.

## Implementation Status

- [x] **Step 1:** Project & target setup, App Group
- [x] **Step 2:** `SettingsManager`, `KeychainHelper`, shared models
- [x] **Step 3:** `TranslationManager` with Free / AI Premium / BYOK engines
- [x] **Step 4:** Keyboard UI (clipboard, QWERTY, tone/relationship, translate & insert)
- [x] **Step 5:** Settings, StoreKit 2 subscription, onboarding flow

## Backend (AI Premium)

The `AIPaidTranslationEngine` expects a POST to `https://api.yourdomain.com/translate`:

```json
// Request
{
  "text": "Hello",
  "sourceLanguage": "en",
  "targetLanguage": "es",
  "tone": "casual",
  "relationship": "friend"
}

// Response
{
  "translatedText": "Hola",
  "tokensUsed": 12
}
```

Replace the `baseURL` in `AIPaidTranslationEngine.swift` with your server endpoint.

## License

Proprietary — All rights reserved.
