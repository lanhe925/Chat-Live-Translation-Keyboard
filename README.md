# LinguaBridge iOS

**Production-ready custom keyboard translator for iOS 17.4+**

Translate incoming copied messages and outgoing typed text across 15 languages with three tiers: free on-device, AI Premium subscription, or Bring Your Own Key.

## Features

| Feature | Description |
|---------|-------------|
| **Custom Keyboard** | QWERTY layout, shift, globe, language swap, haptics |
| **Incoming Translate** | Clipboard → native language bubble |
| **Outgoing Translate** | Type → translate → insert into any chat app |
| **3 Tiers** | Free (Apple Translation), AI Premium (cloud), BYOK (your API key) |
| **Tone & Context** | Formal, flirty, direct + relationship (AI/BYOK) |
| **History** | Local translation log with copy & clear |
| **Subscriptions** | StoreKit 2 monthly plan |
| **Privacy** | Privacy manifests, terms flow, on-device free tier |

## Project Structure

```
LinguaBridge/              Main SwiftUI app
LinguaBridgeKeyboard/      UIKit keyboard extension
LinguaBridgeShared/        Shared engines, settings, history
LinguaBridgeTests/         XCTest unit tests
backend/                   Node.js AI Premium proxy
docs/APP_STORE.md          Submission checklist
```

## Quick Start

### 1. Xcode

```bash
open LinguaBridge.xcodeproj
```

- Set **Development Team** on all 3 targets
- Register App Group + Keychain Access Group (see docs/APP_STORE.md)
- Scheme → StoreKit Configuration → `Products.storekit`
- Build on device, enable keyboard with **Full Access**

### 2. Backend (AI Premium)

```bash
cd backend
cp .env.example .env   # add OPENAI_API_KEY
npm install && npm start
```

Default URL: `http://127.0.0.1:3000/translate`

### 3. Tests

```bash
# iOS — Xcode ⌘U
# Backend
cd backend && npm test
```

## App Tabs

| Tab | Purpose |
|-----|---------|
| **Home** | Tier status, upgrade CTA, quick start |
| **History** | Translation log (shared with keyboard) |
| **Setup** | Keyboard install guide + open Settings |
| **Settings** | Languages, tier, API key, backend URL |

## Deployment

- **iOS:** Follow [docs/APP_STORE.md](docs/APP_STORE.md)
- **Backend:** `docker build -t linguabridge-proxy ./backend`

## License

Proprietary — All rights reserved.
