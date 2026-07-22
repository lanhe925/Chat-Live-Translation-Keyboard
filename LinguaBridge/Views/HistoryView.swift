import SwiftUI

struct HistoryView: View {
    @State private var entries: [TranslationHistoryEntry] = []
    @State private var showClearConfirm = false

    var body: some View {
        Group {
            if entries.isEmpty {
                ContentUnavailableView(
                    "No Translations Yet",
                    systemImage: "clock.arrow.circlepath",
                    description: Text("Translations from the keyboard will appear here.")
                )
            } else {
                List {
                    ForEach(entries) { entry in
                        HistoryRow(entry: entry)
                    }
                    .onDelete(perform: delete)
                }
                .listStyle(.insetGrouped)
            }
        }
        .navigationTitle("History")
        .toolbar {
            if !entries.isEmpty {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Clear", role: .destructive) {
                        showClearConfirm = true
                    }
                }
            }
        }
        .confirmationDialog("Clear all translation history?", isPresented: $showClearConfirm, titleVisibility: .visible) {
            Button("Clear All", role: .destructive) {
                TranslationHistoryStore.shared.clearAll()
                reload()
            }
        }
        .onAppear(perform: reload)
    }

    private func reload() {
        entries = TranslationHistoryStore.shared.loadEntries()
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets {
            TranslationHistoryStore.shared.delete(id: entries[index].id)
        }
        reload()
    }
}

private struct HistoryRow: View {
    let entry: TranslationHistoryEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Label(entry.directionLabel, systemImage: entry.direction == .incoming ? "arrow.down.left" : "arrow.up.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(entry.direction == .incoming ? .blue : .green)
                Spacer()
                Text(entry.createdAt, style: .relative)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }

            Text(entry.originalText)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            Text(entry.translatedText)
                .font(.body)

            HStack {
                Text(entry.languagePairLabel)
                Text("·")
                Text(entry.tier.displayName)
            }
            .font(.caption2)
            .foregroundStyle(.tertiary)
        }
        .padding(.vertical, 4)
        .contextMenu {
            Button {
                UIPasteboard.general.string = entry.translatedText
            } label: {
                Label("Copy Translation", systemImage: "doc.on.doc")
            }
            Button {
                UIPasteboard.general.string = entry.originalText
            } label: {
                Label("Copy Original", systemImage: "doc.on.doc")
            }
        }
    }
}

#Preview {
    NavigationStack {
        HistoryView()
    }
}
