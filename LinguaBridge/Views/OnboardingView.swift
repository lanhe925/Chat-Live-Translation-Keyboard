import SwiftUI

struct OnboardingView: View {
    @Binding var isComplete: Bool
    @State private var currentPage = 0

    private let pages: [(icon: String, title: String, body: String)] = [
        (
            "keyboard",
            "Add LinguaBridge Keyboard",
            "Go to Settings → General → Keyboard → Keyboards → Add New Keyboard → LinguaBridge."
        ),
        (
            "lock.open",
            "Enable Full Access",
            "Tap LinguaBridge in your keyboard list and turn on Allow Full Access. This is required to read copied messages from the clipboard."
        ),
        (
            "doc.on.doc",
            "Translate Incoming Messages",
            "Copy a message in WhatsApp or iMessage, switch to LinguaBridge, and tap Translate Copied Text."
        ),
        (
            "paperplane",
            "Translate & Send Replies",
            "Type your response in your native language on the keyboard, then tap Translate & Insert to send it in the target language."
        )
    ]

    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $currentPage) {
                ForEach(Array(pages.enumerated()), id: \.offset) { index, page in
                    VStack(spacing: 24) {
                        Spacer()
                        Image(systemName: page.icon)
                            .font(.system(size: 72))
                            .foregroundStyle(.blue)
                            .symbolEffect(.bounce, value: currentPage)

                        Text(page.title)
                            .font(.title2.bold())
                            .multilineTextAlignment(.center)

                        Text(page.body)
                            .font(.body)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)

                        Spacer()
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))

            Button(action: advance) {
                Text(currentPage < pages.count - 1 ? "Next" : "Get Started")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
    }

    private func advance() {
        if currentPage < pages.count - 1 {
            withAnimation { currentPage += 1 }
        } else {
            SettingsManager.shared.hasCompletedOnboarding = true
            isComplete = true
        }
    }
}

#Preview {
    OnboardingView(isComplete: .constant(false))
}
