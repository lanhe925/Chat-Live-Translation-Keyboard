import SwiftUI

struct AboutView: View {
    var body: some View {
        List {
            Section {
                HStack {
                    Spacer()
                    VStack(spacing: 8) {
                        Image(systemName: "globe")
                            .font(.system(size: 48))
                            .foregroundStyle(.blue)
                        Text("LinguaBridge")
                            .font(.title2.bold())
                        Text("Version \(AppInfo.versionString)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .listRowBackground(Color.clear)
            }

            Section("Legal") {
                NavigationLink {
                    PrivacyPolicyView()
                } label: {
                    Label("Privacy Policy", systemImage: "hand.raised")
                }
            }

            Section("Support") {
                Link(destination: URL(string: "mailto:support@linguabridge.app")!) {
                    Label("Email Support", systemImage: "envelope")
                }
            }

            Section("Credits") {
                LabeledContent("On-device translation", value: "Apple Translation")
                LabeledContent("Minimum iOS", value: "17.4")
            }
        }
        .navigationTitle("About")
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
