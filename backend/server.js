require("dotenv").config();

const express = require("express");
const cors = require("cors");

const app = express();
const PORT = process.env.PORT || 3000;
const OPENAI_API_KEY = process.env.OPENAI_API_KEY;
const PROXY_AUTH_TOKEN = process.env.PROXY_AUTH_TOKEN || "dev-token";

app.use(cors());
app.use(express.json({ limit: "32kb" }));

function buildSystemPrompt(source, target, tone, relationship) {
  const toneMap = {
    casual: "casual and friendly",
    formal: "formal and professional",
    flirty: "playful and flirty",
    direct: "direct and concise",
  };
  const relMap = {
    friend: "close friends",
    partner: "romantic partners",
    client: "a business client",
    mother_in_law: "a mother-in-law",
    colleague: "work colleagues",
    stranger: "someone they just met",
  };

  return (
    `You are an expert translator. Translate the following text from ${source} to ${target}. ` +
    `Adjust the translation to sound ${toneMap[tone] || tone}. ` +
    `The relationship between the sender and receiver is ${relMap[relationship] || relationship}. ` +
    `Output ONLY the translated text, with no conversational filler.`
  );
}

function authMiddleware(req, res, next) {
  const header = req.headers.authorization || "";
  const token = header.startsWith("Bearer ") ? header.slice(7) : "";
  if (!token) {
    return res.status(401).json({ error: "Missing Bearer token" });
  }
  // In production, validate against your subscription database.
  if (token !== PROXY_AUTH_TOKEN && !token.startsWith("storekit-")) {
    return res.status(403).json({ error: "Invalid subscription token" });
  }
  next();
}

app.get("/health", (_req, res) => {
  res.json({ status: "ok", service: "linguabridge-proxy" });
});

app.post("/translate", authMiddleware, async (req, res) => {
  const { text, sourceLanguage, targetLanguage, tone, relationship } = req.body || {};

  if (!text || !sourceLanguage || !targetLanguage) {
    return res.status(400).json({ error: "text, sourceLanguage, and targetLanguage are required" });
  }

  if (!OPENAI_API_KEY) {
    return res.status(503).json({
      error: "OPENAI_API_KEY not configured. Copy .env.example to .env and add your key.",
    });
  }

  const systemPrompt = buildSystemPrompt(sourceLanguage, targetLanguage, tone, relationship);

  try {
    const response = await fetch("https://api.openai.com/v1/chat/completions", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${OPENAI_API_KEY}`,
      },
      body: JSON.stringify({
        model: process.env.OPENAI_MODEL || "gpt-4o-mini",
        temperature: 0.3,
        messages: [
          { role: "system", content: systemPrompt },
          { role: "user", content: text },
        ],
      }),
    });

    const data = await response.json();

    if (!response.ok) {
      return res.status(response.status).json({
        error: data.error?.message || "OpenAI request failed",
      });
    }

    const translatedText = data.choices?.[0]?.message?.content?.trim();
    const tokensUsed = data.usage?.total_tokens ?? text.length;

    res.json({ translatedText, tokensUsed });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Translation proxy error" });
  }
});

app.listen(PORT, () => {
  console.log(`LinguaBridge proxy listening on http://127.0.0.1:${PORT}`);
  console.log(`POST /translate  —  health: GET /health`);
});
