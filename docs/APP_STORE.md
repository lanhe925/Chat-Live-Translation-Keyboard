# App Store Submission Checklist

## Pre-submission

- [ ] Apple Developer account active ($99/yr)
- [ ] App ID created: `com.linguabridge.ios`
- [ ] Keyboard extension ID: `com.linguabridge.ios.keyboard`
- [ ] App Group: `group.com.linguabridge.shared`
- [ ] Keychain Access Group: `com.linguabridge.ios.shared`
- [ ] In-App Purchase product: `com.linguabridge.ios.premium.monthly`
- [ ] Privacy manifests included (`PrivacyInfo.xcprivacy`)
- [ ] App icon 1024×1024 in Assets.xcassets
- [ ] Screenshots (6.7", 6.5", 5.5" iPhone + iPad if supporting)

## App Store Connect

| Field | Value |
|-------|-------|
| **Name** | LinguaBridge |
| **Subtitle** | Chat Keyboard Translator |
| **Category** | Productivity |
| **Age Rating** | 4+ |
| **Price** | Free (with IAP) |

### Description (draft)

> LinguaBridge is a custom keyboard that translates chat messages in real time. Copy an incoming message to see it in your language. Type your reply and insert a translated message with one tap.
>
> **Free tier:** On-device translation via Apple Intelligence — private and offline.
> **AI Premium:** Tone and relationship-aware translations powered by cloud AI.
> **BYOK:** Use your own OpenAI, Anthropic, or DeepSeek API key.

### Keywords

`translate, keyboard, chat, language, iMessage, WhatsApp, translator, bilingual`

### Privacy Nutrition Labels

| Data Type | Linked to User | Purpose |
|-----------|--------------|---------|
| User Content (text translated) | No | App Functionality |

### Review Notes

> LinguaBridge is a custom keyboard extension. To test:
> 1. Open the app and complete onboarding
> 2. Go to Setup tab → Open Keyboard Settings
> 3. Add LinguaBridge keyboard and enable **Allow Full Access**
> 4. Open Messages, switch to LinguaBridge keyboard (globe key)
> 5. Copy a message, tap "Translate Copied Text"
>
> AI Premium requires our backend or StoreKit sandbox subscription.
> Free tier works offline with on-device Apple Translation (iOS 17.4+).

## Production backend

Deploy `backend/` to your hosting provider:

```bash
docker build -t linguabridge-proxy ./backend
docker run -p 3000:3000 -e OPENAI_API_KEY=sk-... linguabridge-proxy
```

Update the backend URL in the app Settings screen to your production HTTPS endpoint.

## Encryption

`ITSAppUsesNonExemptEncryption` is set to `false` (standard HTTPS only).

## Versioning

Increment `MARKETING_VERSION` and `CURRENT_PROJECT_VERSION` in Xcode before each submission.
