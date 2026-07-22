import Foundation
import Translation

/// On-device translation using Apple's Translation framework (iOS 17.4+).
@available(iOS 17.4, *)
final class NativeTranslationEngine: TranslationService {
    func translate(_ request: TranslationRequest) async throws -> String {
        let trimmed = request.text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { throw TranslationError.emptyInput }

        let source = Locale.Language(identifier: request.sourceLanguageCode)
        let target = Locale.Language(identifier: request.targetLanguageCode)

        let availability = LanguageAvailability()
        let status = await availability.status(from: source, to: target)

        switch status {
        case .installed:
            break
        case .supported:
            throw TranslationError.languageModelUnavailable
        case .unsupported:
            throw TranslationError.networkError("This language pair is not supported on-device.")
        @unknown default:
            throw TranslationError.languageModelUnavailable
        }

        let session = TranslationSession(installedSource: source, target: target)
        let response = try await session.translate(trimmed)
        return response.targetText
    }
}
