const { describe, it, before, after } = require("node:test");
const assert = require("node:assert/strict");

process.env.PROXY_AUTH_TOKEN = "test-token";
process.env.OPENAI_API_KEY = "";

const { buildSystemPrompt } = require("../lib/prompt");
const app = require("../server");

describe("buildSystemPrompt", () => {
  it("includes tone and relationship", () => {
    const prompt = buildSystemPrompt("en", "es", "formal", "client");
    assert.match(prompt, /formal and professional/);
    assert.match(prompt, /business client/);
  });
});

describe("HTTP endpoints", () => {
  let server;
  let port;

  before(async () => {
    await new Promise((resolve) => {
      server = app.listen(0, resolve);
    });
    port = server.address().port;
  });

  after(async () => {
    await new Promise((resolve) => server.close(resolve));
  });

  it("GET /health returns ok", async () => {
    const res = await fetch(`http://127.0.0.1:${port}/health`);
    assert.equal(res.status, 200);
    const body = await res.json();
    assert.equal(body.status, "ok");
  });

  it("POST /translate rejects missing auth", async () => {
    const res = await fetch(`http://127.0.0.1:${port}/translate`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ text: "hi", sourceLanguage: "en", targetLanguage: "es" }),
    });
    assert.equal(res.status, 401);
  });

  it("POST /translate rejects missing OpenAI key", async () => {
    const res = await fetch(`http://127.0.0.1:${port}/translate`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: "Bearer test-token",
      },
      body: JSON.stringify({ text: "hi", sourceLanguage: "en", targetLanguage: "es" }),
    });
    assert.equal(res.status, 503);
  });
});
