import Foundation

struct TranslationHistoryEntry: Identifiable, Codable, Equatable {
    let id: UUID
    let originalText: String
    let translatedText: String
    let sourceLanguageCode: String
    let targetLanguageCode: String
    let direction: Direction
    let tier: TranslationTier
    let createdAt: Date

    enum Direction: String, Codable {
        case incoming
        case outgoing
    }

    init(
        id: UUID = UUID(),
        originalText: String,
        translatedText: String,
        sourceLanguageCode: String,
        targetLanguageCode: String,
        direction: Direction,
        tier: TranslationTier,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.originalText = originalText
        self.translatedText = translatedText
        self.sourceLanguageCode = sourceLanguageCode
        self.targetLanguageCode = targetLanguageCode
        self.direction = direction
        self.tier = tier
        self.createdAt = createdAt
    }

    var directionLabel: String {
        switch direction {
        case .incoming: return "Incoming"
        case .outgoing: return "Outgoing"
        }
    }

    var languagePairLabel: String {
        "\(LanguageOption.named(sourceLanguageCode)) → \(LanguageOption.named(targetLanguageCode))"
    }
}
