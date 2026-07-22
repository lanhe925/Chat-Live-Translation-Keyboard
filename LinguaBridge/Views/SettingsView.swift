import SwiftUI

struct SettingsView: View {
    @State private var nativeLanguage: String
    @State private var targetLanguage: String
    @State private var tier: TranslationTier
    @State private var tone: TranslationTone
    @State private var relationship: TranslationRelationship
    @State private var byokProvider: BYOKProvider
    @State private var backendURL: String
    @State private var apiKey = ""
    @State private var hasStoredKey: Bool
    @State private var saveMessage: String?

    private let settings = SettingsManager.shared

    private var languagesAreSame: Bool {
        nativeLanguage == targetLanguage
    }

    init() {
        let s = SettingsManager.shared
        _nativeLanguage = State(initialValue: s.nativeLanguageCode)
        _targetLanguage = State(initialValue: s.targetLanguageCode)
        _tier = State(initialValue: s.translationTier)
        _tone = State(initialValue: s.defaultTone)
        _relationship = State(initialValue: s.defaultRelationship)
        _byokProvider = State(initialValue: s.byokProvider)
        _backendURL = State(initialValue: s.backendURL)
        _hasStoredKey = State(initialValue: KeychainHelper.hasAPIKey)
    }

    var body: some View {
        Form {
            Section("Languages") {
                Picker("Native Language", selection: $nativeLanguage) {
                    ForEach(LanguageOption.supported) { lang in
                        Text(lang.name).tag(lang.code)
                    }
                }
                Picker("Target Language", selection: $targetLanguage) {
                    ForEach(LanguageOption.supported) { lang in
                        Text(lang.name).tag(lang.code)
                    }
                }

                Button {
                    settings.swapLanguages()
                    nativeLanguage = settings.nativeLanguageCode
                    targetLanguage = settings.targetLanguageCode
                } label: {
                    Label("Swap Languages", systemImage: "arrow.left.arrow.right")
                }

                if languagesAreSame {
                    Label("Native and target languages must differ for translation.", systemImage: "exclamationmark.triangle")
                        .font(.caption)
                        .foregroundStyle(.orange)
                }
            }

            Section("Translation Tier") {
                Picker("Active Tier", selection: $tier) {
                    ForEach(TranslationTier.allCases) { t in
                        Text(t.displayName).tag(t)
                    }
                }
                .pickerStyle(.inline)

                if tier == .free {
                    Text("Uses Apple's on-device Translation framework. Works offline with no tone or relationship adjustments.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            Section("Default Context (AI / BYOK)") {
                Picker("Tone", selection: $tone) {
                    ForEach(TranslationTone.allCases) { t in
                        Text(t.displayName).tag(t)
                    }
                }
                Picker("Relationship", selection: $relationship) {
                    ForEach(TranslationRelationship.allCases) { r in
                        Text(r.displayName).tag(r)
                    }
                }
            }

            if tier == .aiPremium {
                Section("AI Premium") {
                    SubscriptionView()

                    TextField("Backend URL", text: $backendURL)
                        .textContentType(.URL)
                        .keyboardType(.URL)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)

                    Text("Default: \(AppGroupConstants.defaultBackendURL) — run the included `backend/` proxy locally.")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    HStack {
                        Text("Tokens used this month")
                        Spacer()
                        Text("\(settings.monthlyTokensUsed)")
                            .foregroundStyle(.secondary)
                    }

                    Button("Reset Token Counter", role: .destructive) {
                        settings.resetMonthlyTokenUsage()
                        saveMessage = "Token counter reset."
                    }
                }
            }

            if tier == .byok {
                Section("Bring Your Own Key") {
                    Picker("Provider", selection: $byokProvider) {
                        ForEach(BYOKProvider.allCases) { p in
                            Text(p.displayName).tag(p)
                        }
                    }

                    SecureField("API Key", text: $apiKey)
                        .textContentType(.password)
                        .autocorrectionDisabled()

                    if hasStoredKey {
                        Label("API key saved securely in Keychain", systemImage: "checkmark.shield")
                            .font(.caption)
                            .foregroundStyle(.green)
                    }

                    Button("Save API Key") {
                        saveAPIKey()
                    }

                    if hasStoredKey {
                        Button("Remove API Key", role: .destructive) {
                            try? KeychainHelper.deleteAPIKey()
                            hasStoredKey = false
                            apiKey = ""
                            saveMessage = "API key removed."
                        }
                    }
                }
            }

            if let saveMessage {
                Section {
                    Text(saveMessage)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Settings")
        .onChange(of: nativeLanguage) { persist() }
        .onChange(of: targetLanguage) { persist() }
        .onChange(of: tier) { persist() }
        .onChange(of: tone) { persist() }
        .onChange(of: relationship) { persist() }
        .onChange(of: byokProvider) { persist() }
        .onChange(of: backendURL) { persist() }
    }

    private func persist() {
        settings.nativeLanguageCode = nativeLanguage
        settings.targetLanguageCode = targetLanguage
        settings.translationTier = tier
        settings.defaultTone = tone
        settings.defaultRelationship = relationship
        settings.byokProvider = byokProvider
        settings.backendURL = backendURL.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func saveAPIKey() {
        let trimmed = apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            saveMessage = "Enter a valid API key."
            return
        }
        do {
            try KeychainHelper.saveAPIKey(trimmed)
            hasStoredKey = true
            apiKey = ""
            saveMessage = "API key saved to Keychain."
        } catch {
            saveMessage = error.localizedDescription
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
