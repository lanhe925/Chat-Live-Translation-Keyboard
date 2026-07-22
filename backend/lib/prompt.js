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

module.exports = { buildSystemPrompt };
