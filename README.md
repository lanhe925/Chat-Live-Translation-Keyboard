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
LinguaBridgeTests/            # Unit tests (XCTest)
backend/                      # Sample Node.js proxy for AI Premium tier
```

## Requirements

- Xcode 15.4+
- iOS 17.4+ (Apple Translation framework)
- Node.js 18+ (for local backend proxy)
- Apple Developer account (App Groups, Keychain Access Groups, keyboard extension)

## Translation Tiers

| Tier | Engine | Features |
|------|--------|----------|
| **Free** | Apple `Translation` framework | On-device, offline, straight translation |
| **AI Premium** | Backend proxy (`backend/`) | Tone, relationship context, 500K tokens/mo |
| **BYOK** | Direct OpenAI / Anthropic / DeepSeek | User's API key in Keychain, full AI features |

## Getting Started

1. Open `LinguaBridge.xcodeproj` in Xcode.
2. Set your **Development Team** on all three targets (app, keyboard, tests).
3. Register capabilities in Apple Developer Portal:
   - App Group: `group.com.linguabridge.shared`
   - Keychain Access Group: `com.linguabridge.ios.shared`
4. Select the **LinguaBridge** scheme → Edit Scheme → Options → StoreKit Configuration → `Products.storekit`.
5. Start the local backend (for AI Premium testing):
   ```bash
   cd backend && cp .env.example .env
   # Add OPENAI_API_KEY to .env
   npm install && npm start
   ```
6. Build and run on a **physical device** (keyboard extensions work best on device).
7. Enable keyboard: **Settings → General → Keyboard → Keyboards → LinguaBridge → Allow Full Access**.

## Running Tests

In Xcode: **⌘U** or Product → Test. Tests cover settings, prompt building, engine factory routing, and translation manager logic.

## Keyboard Features

- **⇧ Shift** — toggle uppercase keys
- **🌐 Globe** — switch to next keyboard
- **↔ Swap** — swap native/target languages inline
- **return** — insert newline into host app
- Haptic feedback on key presses
- Activity spinner during translation

## Backend (AI Premium)

See [backend/README.md](backend/README.md). Default URL: `http://127.0.0.1:3000/translate` (configurable in Settings).

## Implementation Status

- [x] Steps 1–5: Full app, keyboard, settings, subscriptions, onboarding
- [x] Unit tests (`LinguaBridgeTests`)
- [x] Sample Node.js translation proxy
- [x] Keyboard enhancements (shift, globe, swap, haptics)

## License

Proprietary — All rights reserved.
