import Foundation

/// Routes translation requests to OpenAI, Anthropic, or DeepSeek using a user-supplied API key.
final class BYOKTranslationEngine: TranslationService {
    private let settings = SettingsManager.shared

    func translate(_ request: TranslationRequest) async throws -> String {
        let trimmed = request.text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { throw TranslationError.emptyInput }
        guard let apiKey = KeychainHelper.readAPIKey() else { throw TranslationError.missingAPIKey }

        let provider = settings.byokProvider
        let systemPrompt = TranslationPromptBuilder.systemPrompt(
            from: request.sourceLanguageCode,
            to: request.targetLanguageCode,
            tone: request.tone,
            relationship: request.relationship
        )

        switch provider {
        case .openAI, .deepSeek:
            return try await translateOpenAICompatible(
                url: provider.chatCompletionsURL,
                apiKey: apiKey,
                model: provider.defaultModel,
                systemPrompt: systemPrompt,
                userText: trimmed,
                authHeader: "Bearer \(apiKey)"
            )
        case .anthropic:
            return try await translateAnthropic(
                apiKey: apiKey,
                model: provider.defaultModel,
                systemPrompt: systemPrompt,
                userText: trimmed
            )
        }
    }

    // MARK: - OpenAI / DeepSeek

    private func translateOpenAICompatible(
        url: URL,
        apiKey: String,
        model: String,
        systemPrompt: String,
        userText: String,
        authHeader: String
    ) async throws -> String {
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue(authHeader, forHTTPHeaderField: "Authorization")

        let body: [String: Any] = [
            "model": model,
            "messages": [
                ["role": "system", "content": systemPrompt],
                ["role": "user", "content": userText]
            ],
            "temperature": 0.3
        ]
        urlRequest.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        try validateHTTP(response: response, data: data)

        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let choices = json["choices"] as? [[String: Any]],
              let first = choices.first,
              let message = first["message"] as? [String: Any],
              let content = message["content"] as? String else {
            throw TranslationError.invalidResponse
        }
        return content.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    // MARK: - Anthropic

    private func translateAnthropic(
        apiKey: String,
        model: String,
        systemPrompt: String,
        userText: String
    ) async throws -> String {
        var urlRequest = URLRequest(url: BYOKProvider.anthropic.chatCompletionsURL)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        urlRequest.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")

        let body: [String: Any] = [
            "model": model,
            "max_tokens": 1024,
            "system": systemPrompt,
            "messages": [
                ["role": "user", "content": userText]
            ]
        ]
        urlRequest.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        try validateHTTP(response: response, data: data)

        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let content = json["content"] as? [[String: Any]],
              let first = content.first,
              let text = first["text"] as? String else {
            throw TranslationError.invalidResponse
        }
        return text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func validateHTTP(response: URLResponse, data: Data) throws {
        guard let http = response as? HTTPURLResponse else {
            throw TranslationError.networkError("Invalid server response.")
        }
        guard (200...299).contains(http.statusCode) else {
            let message = String(data: data, encoding: .utf8) ?? "HTTP \(http.statusCode)"
            throw TranslationError.networkError(message)
        }
    }
}
