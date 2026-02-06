import SwiftUI

struct SubscriptionView: View {
    @State private var isPremium = false

    var body: some View {
        ScrollView {
            VStack(spacing: FuelTheme.Spacing.xxl) {
                // Status card
                VStack(spacing: FuelTheme.Spacing.md) {
                    Image(systemName: isPremium ? "crown.fill" : "crown")
                        .font(.system(size: 48))
                        .foregroundStyle(isPremium ? Color.streakAmber : Color.fuelSecondaryText)

                    Text(isPremium ? "Premium Active" : "Free Plan")
                        .font(FuelTheme.Typography.title1)
                        .foregroundStyle(Color.fuelPrimaryText)

                    Text(isPremium ? "You have access to all features" : "Upgrade to unlock all features")
                        .font(FuelTheme.Typography.body)
                        .foregroundStyle(Color.fuelSecondaryText)
                }
                .padding(.top, FuelTheme.Spacing.xxl)

                // Features list
                VStack(alignment: .leading, spacing: FuelTheme.Spacing.md) {
                    featureRow(icon: "camera.fill", text: "Unlimited AI food scanning", included: true)
                    featureRow(icon: "chart.bar.fill", text: "Advanced analytics", included: isPremium)
                    featureRow(icon: "icloud.fill", text: "Cloud sync", included: isPremium)
                    featureRow(icon: "bell.fill", text: "Smart reminders", included: isPremium)
                    featureRow(icon: "person.2.fill", text: "Priority support", included: isPremium)
                }
                .padding(FuelTheme.Spacing.xl)
                .background(Color.fuelCardBackground)
                .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
                .padding(.horizontal, FuelTheme.Spacing.xl)

                if !isPremium {
                    // Pricing cards
                    VStack(spacing: FuelTheme.Spacing.md) {
                        pricingCard(title: "Monthly", price: "$9.99", period: "/month", highlight: false)
                        pricingCard(title: "Yearly", price: "$59.99", period: "/year", highlight: true)
                    }
                    .padding(.horizontal, FuelTheme.Spacing.xl)

                    PrimaryButton(title: "Start Free Trial") {
                        // StoreKit purchase
                    }
                    .padding(.horizontal, FuelTheme.Spacing.xl)

                    Button("Restore Purchases") {
                        // Restore
                    }
                    .font(FuelTheme.Typography.subheadline)
                    .foregroundStyle(Color.fuelSecondaryText)

                    Text("7-day free trial, cancel anytime")
                        .font(FuelTheme.Typography.caption2)
                        .foregroundStyle(Color.fuelTertiaryText)
                }
            }
            .padding(.bottom, FuelTheme.Spacing.xxl)
        }
        .background(Color.fuelBackground)
        .navigationTitle("Subscription")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func featureRow(icon: String, text: String, included: Bool) -> some View {
        HStack(spacing: FuelTheme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundStyle(included ? Color.fuelGreen : Color.fuelTertiaryText)
                .frame(width: 24)

            Text(text)
                .font(FuelTheme.Typography.body)
                .foregroundStyle(included ? Color.fuelPrimaryText : Color.fuelTertiaryText)

            Spacer()

            Image(systemName: included ? "checkmark.circle.fill" : "xmark.circle")
                .foregroundStyle(included ? Color.fuelGreen : Color.fuelTertiaryText)
        }
    }

    private func pricingCard(title: String, price: String, period: String, highlight: Bool) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                Text(title)
                    .font(FuelTheme.Typography.headline)
                    .foregroundStyle(Color.fuelPrimaryText)

                if highlight {
                    Text("Save 50%")
                        .font(FuelTheme.Typography.caption2)
                        .foregroundStyle(Color.fuelGreen)
                }
            }

            Spacer()

            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(price)
                    .font(FuelTheme.Typography.title2)
                    .foregroundStyle(Color.fuelPrimaryText)
                Text(period)
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(Color.fuelSecondaryText)
            }
        }
        .padding(FuelTheme.Spacing.lg)
        .background(Color.fuelCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))
        .overlay(
            RoundedRectangle(cornerRadius: FuelTheme.Radius.lg)
                .stroke(highlight ? Color.fuelGreen : Color.clear, lineWidth: 2)
        )
    }
}

#Preview {
    NavigationStack {
        SubscriptionView()
    }
}
