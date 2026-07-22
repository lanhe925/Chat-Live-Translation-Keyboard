import SwiftUI
import StoreKit

struct SubscriptionView: View {
    @ObservedObject var subscriptionManager = SubscriptionManager.shared

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Label("AI Premium", systemImage: "sparkles")
                .font(.headline)

            Text("Advanced translations with tone and relationship context, powered by cloud AI. Includes 500K tokens per month.")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            if subscriptionManager.isSubscribed {
                HStack {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.green)
                    Text("Active subscription")
                        .font(.subheadline.weight(.medium))
                }
            } else if let product = subscriptionManager.products.first {
                Button {
                    Task { await subscriptionManager.purchase(product) }
                } label: {
                    if subscriptionManager.isLoading {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                    } else {
                        Text("Subscribe — \(product.displayPrice)/month")
                            .frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(subscriptionManager.isLoading)
            } else {
                ProgressView("Loading plans…")
            }

            Button("Restore Purchases") {
                Task { await subscriptionManager.restorePurchases() }
            }
            .font(.footnote)

            if subscriptionManager.isSubscribed {
                Button("Manage Subscription") {
                    Task { await subscriptionManager.showManageSubscriptions() }
                }
                .font(.footnote)
            }

            if let error = subscriptionManager.errorMessage {
                Text(error)
                    .font(.caption)
                    .foregroundStyle(.red)
            }
        }
        .task {
            await subscriptionManager.loadProducts()
            await subscriptionManager.updateSubscriptionStatus()
        }
    }
}

#Preview {
    SubscriptionView()
        .padding()
}
