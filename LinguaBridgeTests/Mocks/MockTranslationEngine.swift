import Foundation
@testable import LinguaBridge

final class MockTranslationEngine: TranslationService {
    var lastRequest: TranslationRequest?
    var resultToReturn = "translated"
    var errorToThrow: Error?

    func translate(_ request: TranslationRequest) async throws -> String {
        lastRequest = request
        if let errorToThrow { throw errorToThrow }
        return resultToReturn
    }
}
