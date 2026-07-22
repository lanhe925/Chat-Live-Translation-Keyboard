import Foundation

// MARK: - Translation Tier

enum TranslationTier: String, CaseIterable, Codable, Identifiable {
    case free
    case aiPremium
    case byok

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .free: return "Free (On-Device)"
        case .aiPremium: return "AI Premium"
        case .byok: return "Bring Your Own Key"
        }
    }

    var supportsToneAndRelationship: Bool {
        self != .free
    }
}

// MARK: - Tone

enum TranslationTone: String, CaseIterable, Codable, Identifiable {
    case casual
    case formal
    case flirty
    case direct

    var id: String { rawValue }

    var displayName: String {
        rawValue.capitalized
    }

    var promptDescription: String {
        switch self {
        case .casual: return "casual and friendly"
        case .formal: return "formal and professional"
        case .flirty: return "playful and flirty"
        case .direct: return "direct and concise"
        }
    }
}

// MARK: - Relationship

enum TranslationRelationship: String, CaseIterable, Codable, Identifiable {
    case friend
    case partner
    case client
    case motherInLaw = "mother_in_law"
    case colleague
    case stranger

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .friend: return "Friend"
        case .partner: return "Partner"
        case .client: return "Client"
        case .motherInLaw: return "Mother-in-law"
        case .colleague: return "Colleague"
        case .stranger: return "Stranger"
        }
    }

    var promptDescription: String {
        switch self {
        case .friend: return "close friends"
        case .partner: return "romantic partners"
        case .client: return "a business client"
        case .motherInLaw: return "a mother-in-law"
        case .colleague: return "work colleagues"
        case .stranger: return "someone they just met"
        }
    }
}

// MARK: - BYOK Provider

enum BYOKProvider: String, CaseIterable, Codable, Identifiable {
    case openAI
    case anthropic
    case deepSeek

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .openAI: return "OpenAI"
        case .anthropic: return "Anthropic"
        case .deepSeek: return "DeepSeek"
        }
    }

    var defaultModel: String {
        switch self {
        case .openAI: return "gpt-4o-mini"
        case .anthropic: return "claude-3-5-haiku-20241022"
        case .deepSeek: return "deepseek-chat"
        }
    }

    var chatCompletionsURL: URL {
        switch self {
        case .openAI:
            return URL(string: "https://api.openai.com/v1/chat/completions")!
        case .anthropic:
            return URL(string: "https://api.anthropic.com/v1/messages")!
        case .deepSeek:
            return URL(string: "https://api.deepseek.com/v1/chat/completions")!
        }
    }
}

// MARK: - Language

struct LanguageOption: Identifiable, Hashable {
    let code: String
    let name: String

    var id: String { code }

    static let supported: [LanguageOption] = [
        LanguageOption(code: "en", name: "English"),
        LanguageOption(code: "es", name: "Spanish"),
        LanguageOption(code: "fr", name: "French"),
        LanguageOption(code: "de", name: "German"),
        LanguageOption(code: "it", name: "Italian"),
        LanguageOption(code: "pt", name: "Portuguese"),
        LanguageOption(code: "zh", name: "Chinese"),
        LanguageOption(code: "ja", name: "Japanese"),
        LanguageOption(code: "ko", name: "Korean"),
        LanguageOption(code: "ar", name: "Arabic"),
        LanguageOption(code: "hi", name: "Hindi"),
        LanguageOption(code: "ru", name: "Russian"),
        LanguageOption(code: "vi", name: "Vietnamese"),
        LanguageOption(code: "th", name: "Thai"),
        LanguageOption(code: "tr", name: "Turkish")
    ]

    static func named(_ code: String) -> String {
        supported.first { $0.code == code }?.name ?? code.uppercased()
    }
}

// MARK: - Translation Request / Error

struct TranslationRequest {
    let text: String
    let sourceLanguageCode: String
    let targetLanguageCode: String
    let tone: TranslationTone
    let relationship: TranslationRelationship
}

enum TranslationError: LocalizedError {
    case emptyInput
    case missingAPIKey
    case missingSubscriptionToken
    case languageModelUnavailable
    case networkError(String)
    case invalidResponse
    case rateLimitExceeded
    case unsupportedTier

    var errorDescription: String? {
        switch self {
        case .emptyInput:
            return "No text to translate."
        case .missingAPIKey:
            return "Add your API key in the LinguaBridge app settings."
        case .missingSubscriptionToken:
            return "An active AI Premium subscription is required."
        case .languageModelUnavailable:
            return "Download the language pack in Settings → General → Language & Region."
        case .networkError(let message):
            return message
        case .invalidResponse:
            return "Could not parse the translation response."
        case .rateLimitExceeded:
            return "Monthly token limit reached. Upgrade or wait until next billing cycle."
        case .unsupportedTier:
            return "Selected translation tier is not available."
        }
    }
}
