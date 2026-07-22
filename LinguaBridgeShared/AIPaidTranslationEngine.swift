import Foundation

/// Proxies translation requests through the developer's backend for AI Premium subscribers.
final class AIPaidTranslationEngine: TranslationService {
    private let settings: SettingsManager
    private let monthlyTokenLimit = 500_000
    private let urlSession: URLSession

    init(settings: SettingsManager = .shared, urlSession: URLSession = .shared) {
        self.settings = settings
        self.urlSession = urlSession
    }

    func translate(_ request: TranslationRequest) async throws -> String {
        let trimmed = request.text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { throw TranslationError.emptyInput }
        guard settings.isPremiumSubscribed else { throw TranslationError.missingSubscriptionToken }
        guard settings.monthlyTokensUsed < monthlyTokenLimit else { throw TranslationError.rateLimitExceeded }
        guard let token = settings.subscriptionAuthToken, !token.isEmpty else {
            throw TranslationError.missingSubscriptionToken
        }
        guard let baseURL = URL(string: settings.backendURL) else {
            throw TranslationError.networkError("Invalid backend URL in settings.")
        }

        var urlRequest = URLRequest(url: baseURL)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")

        let body: [String: Any] = [
            "text": trimmed,
            "sourceLanguage": request.sourceLanguageCode,
            "targetLanguage": request.targetLanguageCode,
            "tone": request.tone.rawValue,
            "relationship": request.relationship.rawValue
        ]
        urlRequest.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await urlSession.data(for: urlRequest)

        guard let http = response as? HTTPURLResponse else {
            throw TranslationError.networkError("Invalid server response.")
        }

        switch http.statusCode {
        case 200...299:
            break
        case 429:
            throw TranslationError.rateLimitExceeded
        default:
            let message = String(data: data, encoding: .utf8) ?? "HTTP \(http.statusCode)"
            throw TranslationError.networkError(message)
        }

        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let translated = json["translatedText"] as? String else {
            throw TranslationError.invalidResponse
        }

        if let tokens = json["tokensUsed"] as? Int {
            settings.monthlyTokensUsed += tokens
        } else {
            settings.monthlyTokensUsed += trimmed.count
        }

        return translated.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
