# LinguaBridge Translation Proxy

Sample backend for the **AI Premium** tier. Receives translation requests from the iOS app and forwards them to OpenAI.

## Quick start

```bash
cd backend
cp .env.example .env
# Edit .env and set OPENAI_API_KEY
npm install
npm start
```

The iOS app defaults to `http://127.0.0.1:3000/translate` (works in Simulator).

## Endpoints

### `GET /health`

Health check.

### `POST /translate`

**Headers:** `Authorization: Bearer <token>`

**Body:**

```json
{
  "text": "Hello, how are you?",
  "sourceLanguage": "en",
  "targetLanguage": "es",
  "tone": "casual",
  "relationship": "friend"
}
```

**Response:**

```json
{
  "translatedText": "Hola, ¿cómo estás?",
  "tokensUsed": 48
}
```

## Environment variables

| Variable | Description |
|----------|-------------|
| `OPENAI_API_KEY` | Your OpenAI API key (required) |
| `OPENAI_MODEL` | Model name (default: `gpt-4o-mini`) |
| `PORT` | Server port (default: `3000`) |
| `PROXY_AUTH_TOKEN` | Dev auth token (default: `dev-token`) |

## Production notes

- Replace the simple Bearer check with real subscription validation (RevenueCat webhook, your DB, etc.).
- Deploy to Fly.io, Railway, Vercel serverless, or AWS Lambda.
- Update the backend URL in the LinguaBridge app Settings screen.
- Use HTTPS in production.
