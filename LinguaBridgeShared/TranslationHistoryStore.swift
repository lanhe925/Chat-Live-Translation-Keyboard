import Foundation

/// Persists recent translations in the App Group container (shared by app and keyboard).
final class TranslationHistoryStore {
    static let shared = TranslationHistoryStore()

    private let maxEntries = 100
    private let fileURL: URL?
    private let queue = DispatchQueue(label: "com.linguabridge.history", qos: .utility)

    init(fileURL: URL? = TranslationHistoryStore.defaultFileURL()) {
        self.fileURL = fileURL
    }

    private static func defaultFileURL() -> URL? {
        FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: AppGroupConstants.identifier)?
            .appendingPathComponent("translation_history.json")
    }

    func loadEntries() -> [TranslationHistoryEntry] {
        queue.sync { loadEntriesUnlocked() }
    }

    func add(
        originalText: String,
        translatedText: String,
        sourceLanguageCode: String,
        targetLanguageCode: String,
        direction: TranslationHistoryEntry.Direction,
        tier: TranslationTier
    ) {
        let entry = TranslationHistoryEntry(
            originalText: originalText,
            translatedText: translatedText,
            sourceLanguageCode: sourceLanguageCode,
            targetLanguageCode: targetLanguageCode,
            direction: direction,
            tier: tier
        )
        queue.sync {
            var entries = loadEntriesUnlocked()
            entries.insert(entry, at: 0)
            if entries.count > maxEntries {
                entries = Array(entries.prefix(maxEntries))
            }
            saveEntriesUnlocked(entries)
        }
    }

    func delete(id: UUID) {
        queue.sync {
            var entries = loadEntriesUnlocked()
            entries.removeAll { $0.id == id }
            saveEntriesUnlocked(entries)
        }
    }

    func clearAll() {
        queue.sync { saveEntriesUnlocked([]) }
    }

    private func loadEntriesUnlocked() -> [TranslationHistoryEntry] {
        guard let fileURL,
              let data = try? Data(contentsOf: fileURL),
              let entries = try? JSONDecoder().decode([TranslationHistoryEntry].self, from: data) else {
            return []
        }
        return entries.sorted { $0.createdAt > $1.createdAt }
    }

    private func saveEntriesUnlocked(_ entries: [TranslationHistoryEntry]) {
        guard let fileURL,
              let data = try? JSONEncoder().encode(entries) else { return }
        try? data.write(to: fileURL, options: .atomic)
    }
}
