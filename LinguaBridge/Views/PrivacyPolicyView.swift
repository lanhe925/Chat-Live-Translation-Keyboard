import SwiftUI

struct PrivacyPolicyView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Privacy Policy")
                    .font(.title.bold())

                Text("Last updated: July 22, 2026")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Group {
                    section("Overview", "LinguaBridge is a custom keyboard that translates messages. We are committed to protecting your privacy.")

                    section("Data We Process", """
                    • Text you type or choose to translate
                    • Language and settings preferences (stored on-device via App Group)
                    • Optional API keys you provide (BYOK tier, stored in iOS Keychain)
                    • Subscription status (StoreKit)
                    """)

                    section("Translation Tiers", """
                    Free: Translations run entirely on-device using Apple's Translation framework. No text is sent to our servers.

                    AI Premium: Text is sent to our translation proxy to enable advanced tone and relationship context.

                    BYOK: Text is sent directly from your device to the AI provider you configure (OpenAI, Anthropic, or DeepSeek). We do not intercept BYOK traffic.
                    """)

                    section("Clipboard Access", "The keyboard reads the clipboard only when you tap \"Translate Copied Text.\" iOS displays a paste notification. We do not read the clipboard in the background.")

                    section("Translation History", "Recent translations are stored locally in the App Group container on your device. You can clear history at any time from the History tab.")

                    section("Third Parties", "AI Premium may use OpenAI via our proxy. BYOK tier uses providers you select. Apple's StoreKit handles payments.")

                    section("Contact", "Questions? Email support@linguabridge.app")
                }
            }
            .padding()
        }
        .navigationTitle("Privacy")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func section(_ title: String, _ body: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.headline)
            Text(body).font(.subheadline).foregroundStyle(.secondary)
        }
    }
}

#Preview {
    NavigationStack {
        PrivacyPolicyView()
    }
}
