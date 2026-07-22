import SwiftUI

struct ContentView: View {
    @State private var showOnboarding = !SettingsManager.shared.hasCompletedOnboarding
    @State private var showTerms = !SettingsManager.shared.hasAcceptedTerms
    @State private var showPaywall = false

    var body: some View {
        Group {
            if showOnboarding {
                OnboardingView(isComplete: $showOnboarding)
            } else if showTerms {
                TermsAcceptanceView(isAccepted: $showTerms)
            } else {
                mainTabs
            }
        }
        .sheet(isPresented: $showPaywall) {
            PaywallView()
        }
    }

    private var mainTabs: some View {
        TabView {
            homeTab
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            NavigationStack {
                HistoryView()
            }
            .tabItem {
                Label("History", systemImage: "clock.arrow.circlepath")
            }

            NavigationStack {
                KeyboardSetupView()
            }
            .tabItem {
                Label("Setup", systemImage: "keyboard")
            }

            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape")
            }
        }
    }

    private var homeTab: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    Image(systemName: "globe")
                        .font(.system(size: 64))
                        .foregroundStyle(.blue)

                    Text("LinguaBridge")
                        .font(.largeTitle.bold())

                    Text("Switch to the LinguaBridge keyboard in any chat app to translate messages on the fly.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    tierCard

                    if !SettingsManager.shared.isPremiumSubscribed {
                        Button {
                            showPaywall = true
                        } label: {
                            HStack {
                                Image(systemName: "sparkles")
                                Text("Upgrade to AI Premium")
                            }
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(colors: [.purple, .blue], startPoint: .leading, endPoint: .trailing)
                            )
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .padding(.horizontal)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        quickStep(number: "1", text: "Copy an incoming message in your chat app")
                        quickStep(number: "2", text: "Open LinguaBridge keyboard → Translate Copied Text")
                        quickStep(number: "3", text: "Type your reply → Translate & Insert")
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)

                    NavigationLink {
                        AboutView()
                    } label: {
                        Label("About LinguaBridge", systemImage: "info.circle")
                    }
                    .font(.footnote)

                    Button("Replay Onboarding") {
                        showOnboarding = true
                    }
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                }
                .padding(.vertical, 32)
            }
            .navigationTitle("LinguaBridge")
        }
    }

    private var tierCard: some View {
        let settings = SettingsManager.shared
        let tier = settings.effectiveTier
        return VStack(spacing: 8) {
            Text("Active Tier")
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(tier.displayName)
                .font(.title3.bold())
            Text("\(LanguageOption.named(settings.nativeLanguageCode)) → \(LanguageOption.named(settings.targetLanguageCode))")
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.tertiarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
    }

    private func quickStep(number: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(number)
                .font(.caption.bold())
                .frame(width: 24, height: 24)
                .background(Color.blue)
                .foregroundStyle(.white)
                .clipShape(Circle())
            Text(text)
                .font(.subheadline)
        }
    }
}

#Preview {
    ContentView()
}
