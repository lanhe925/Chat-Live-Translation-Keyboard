import Foundation

protocol TranslationService {
    func translate(_ request: TranslationRequest) async throws -> String
}
