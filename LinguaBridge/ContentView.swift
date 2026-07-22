import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "globe")
                    .font(.system(size: 56))
                    .foregroundStyle(.tint)

                Text("LinguaBridge")
                    .font(.largeTitle.bold())

                Text("Custom keyboard translator")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text("Project setup complete. Settings and onboarding will be added in later steps.")
                    .font(.footnote)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            }
            .padding()
            .navigationTitle("LinguaBridge")
        }
    }
}

#Preview {
    ContentView()
}
