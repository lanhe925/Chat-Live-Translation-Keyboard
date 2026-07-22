import SwiftUI

struct KeyboardSetupView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "keyboard")
                    .font(.system(size: 56))
                    .foregroundStyle(.blue)
                    .padding(.top, 24)

                Text("Enable LinguaBridge Keyboard")
                    .font(.title2.bold())

                VStack(alignment: .leading, spacing: 20) {
                    setupStep(number: 1, title: "Add Keyboard", detail: "Settings → General → Keyboard → Keyboards → Add New Keyboard → LinguaBridge")
                    setupStep(number: 2, title: "Allow Full Access", detail: "Tap LinguaBridge in the list and enable Allow Full Access. Required for clipboard translation.")
                    setupStep(number: 3, title: "Switch Keyboards", detail: "In any chat app, tap the 🌐 globe key until LinguaBridge appears.")
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))

                Button {
                    openKeyboardSettings()
                } label: {
                    Label("Open Keyboard Settings", systemImage: "gear")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                Button {
                    openAppSettings()
                } label: {
                    Label("Open App Settings", systemImage: "app.badge")
                        .font(.subheadline)
                }

                Text("Full Access lets the keyboard read copied messages. LinguaBridge never stores clipboard data beyond your translation history.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
        }
        .navigationTitle("Setup")
    }

    private func setupStep(number: Int, title: String, detail: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Text("\(number)")
                .font(.caption.bold())
                .frame(width: 28, height: 28)
                .background(Color.blue)
                .foregroundStyle(.white)
                .clipShape(Circle())
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.headline)
                Text(detail).font(.subheadline).foregroundStyle(.secondary)
            }
        }
    }

    private func openKeyboardSettings() {
        if let url = URL(string: "App-prefs:General&path=Keyboard") {
            UIApplication.shared.open(url)
        } else {
            openAppSettings()
        }
    }

    private func openAppSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
}

#Preview {
    NavigationStack {
        KeyboardSetupView()
    }
}
