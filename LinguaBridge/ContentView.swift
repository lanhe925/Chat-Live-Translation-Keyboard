import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "globe")
                    .font(.system(size: 64))
                    .foregroundStyle(.blue)

                Text("LinguaBridge")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Custom Keyboard Translator")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text("Configure your languages, subscription, and keyboard settings here.")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            }
            .navigationTitle("LinguaBridge")
        }
    }
}

#Preview {
    ContentView()
}
