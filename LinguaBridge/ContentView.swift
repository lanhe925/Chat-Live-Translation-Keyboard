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

                Text("Step 1 complete: project targets and App Group are configured.")
                    .font(.footnote)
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
