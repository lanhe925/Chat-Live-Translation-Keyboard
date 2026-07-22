import SwiftUI
import StoreKit

struct PaywallView: View {
    @ObservedObject var subscriptionManager = SubscriptionManager.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                VStack(spacing: 12) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 56))
                        .foregroundStyle(.purple)
                    Text("Unlock AI Premium")
                        .font(.largeTitle.bold())
                    Text("Advanced translations with tone, relationship context, and 500K tokens per month.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 32)

                VStack(alignment: .leading, spacing: 16) {
                    featureRow("Tone control", "Formal, casual, flirty, direct", "waveform")
                    featureRow("Relationship context", "Friend, client, partner, and more", "person.2")
                    featureRow("Cloud AI", "Powered by advanced language models", "cloud")
                    featureRow("500K tokens/mo", "Generous monthly allowance", "chart.bar")
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 16))

                if subscriptionManager.isSubscribed {
                    Label("You're subscribed!", systemImage: "checkmark.seal.fill")
                        .font(.headline)
                        .foregroundStyle(.green)
                } else if let product = subscriptionManager.products.first {
                    Button {
                        Task { await subscriptionManager.purchase(product) }
                    } label: {
                        Group {
                            if subscriptionManager.isLoading {
                                ProgressView()
                            } else {
                                Text("Subscribe for \(product.displayPrice)/month")
                            }
                        }
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.purple)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(subscriptionManager.isLoading)
                } else {
                    ProgressView("Loading plans…")
                }

                Button("Restore Purchases") {
                    Task { await subscriptionManager.restorePurchases() }
                }
                .font(.footnote)

                if let error = subscriptionManager.errorMessage {
                    Text(error)
                        .font(.caption)
                        .foregroundStyle(.red)
                }

                Text("Payment charged to your Apple ID. Auto-renews unless cancelled 24h before period ends.")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .multilineTextAlignment(.center)
            }
            .padding(24)
        }
        .task {
            await subscriptionManager.loadProducts()
            await subscriptionManager.updateSubscriptionStatus()
        }
        .onChange(of: subscriptionManager.isSubscribed) { subscribed in
            if subscribed { dismiss() }
        }
    }

    private func featureRow(_ title: String, _ subtitle: String, _ icon: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.purple)
                .frame(width: 32)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.subheadline.weight(.semibold))
                Text(subtitle).font(.caption).foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    PaywallView()
}
