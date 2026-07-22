import SwiftUI

struct TermsAcceptanceView: View {
    @Binding var isAccepted: Bool
    @State private var showPrivacy = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "checkmark.shield")
                .font(.system(size: 64))
                .foregroundStyle(.blue)

            Text("Terms & Privacy")
                .font(.title.bold())

            Text("By continuing, you agree to our Terms of Service and Privacy Policy. LinguaBridge processes text you choose to translate. Clipboard access is used only when you tap Translate Copied Text.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Button("Read Privacy Policy") {
                showPrivacy = true
            }
            .font(.subheadline)

            Spacer()

            Button {
                SettingsManager.shared.hasAcceptedTerms = true
                isAccepted = true
            } label: {
                Text("I Agree")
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
        .sheet(isPresented: $showPrivacy) {
            NavigationStack {
                PrivacyPolicyView()
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button("Done") { showPrivacy = false }
                        }
                    }
            }
        }
    }
}

#Preview {
    TermsAcceptanceView(isAccepted: .constant(false))
}
