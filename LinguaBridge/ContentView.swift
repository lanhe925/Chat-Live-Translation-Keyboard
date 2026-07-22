import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "globe")
                    .font(.system(size: 64))
                    .foregroundStyle(.blue)

                Text("LinguaBridge")
                    .font(.largeTitle.bold())

                Text("Custom Keyboard Translator")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text("Settings and onboarding will be implemented in Step 5.")
                    .font(.footnote)
                    .foregroundStyle(.tertiary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .navigationTitle("LinguaBridge")
        }
    }
}

#Preview {
    ContentView()
}
