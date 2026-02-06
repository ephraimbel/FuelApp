import SwiftUI

struct PaywallView: View {
    @Environment(OnboardingViewModel.self) private var viewModel
    @State private var selectedPlan: PaywallPlan = .yearly

    enum PaywallPlan {
        case monthly
        case yearly

        var title: String {
            switch self {
            case .monthly: return "Monthly"
            case .yearly: return "Yearly"
            }
        }

        var price: String {
            switch self {
            case .monthly: return "$9.99/mo"
            case .yearly: return "$59.99/yr"
            }
        }

        var savings: String? {
            switch self {
            case .monthly: return nil
            case .yearly: return "Save 50%"
            }
        }
    }

    var body: some View {
        VStack(spacing: FuelTheme.Spacing.xl) {
            Spacer()

            // Header
            VStack(spacing: FuelTheme.Spacing.sm) {
                Image(systemName: "crown.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(Color.streakAmber)
                    .fadeIn()

                Text("Unlock Fuel Premium")
                    .font(FuelTheme.Typography.title1)
                    .foregroundStyle(Color.fuelPrimaryText)
                    .fadeIn(delay: 0.1)

                Text("Get unlimited AI scans and more")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .fadeIn(delay: 0.2)
            }

            // Features
            VStack(alignment: .leading, spacing: FuelTheme.Spacing.md) {
                featureRow(icon: "camera.fill", text: "Unlimited AI food scanning")
                featureRow(icon: "chart.bar.fill", text: "Advanced analytics & insights")
                featureRow(icon: "icloud.fill", text: "Cloud sync across devices")
                featureRow(icon: "bell.fill", text: "Smart meal reminders")
                featureRow(icon: "person.2.fill", text: "Priority support")
            }
            .padding(FuelTheme.Spacing.xl)
            .background(Color.fuelCardBackground)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
            .fadeIn(delay: 0.3)

            // Plan selection
            HStack(spacing: FuelTheme.Spacing.md) {
                planCard(plan: .monthly)
                planCard(plan: .yearly)
            }
            .fadeIn(delay: 0.4)

            Spacer()

            // CTA
            VStack(spacing: FuelTheme.Spacing.md) {
                PrimaryButton(title: "Start Free Trial") {
                    viewModel.nextStep()
                }

                Button("Skip for now") {
                    viewModel.nextStep()
                }
                .font(FuelTheme.Typography.subheadline)
                .foregroundStyle(Color.fuelSecondaryText)
            }

            Text("7-day free trial, cancel anytime")
                .font(FuelTheme.Typography.caption2)
                .foregroundStyle(Color.fuelTertiaryText)
        }
        .padding(.horizontal, FuelTheme.Spacing.xl)
    }

    private func featureRow(icon: String, text: String) -> some View {
        HStack(spacing: FuelTheme.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundStyle(Color.fuelGreen)
                .frame(width: 24)

            Text(text)
                .font(FuelTheme.Typography.body)
                .foregroundStyle(Color.fuelPrimaryText)
        }
    }

    private func planCard(plan: PaywallPlan) -> some View {
        Button {
            HapticManager.shared.selection()
            selectedPlan = plan
        } label: {
            VStack(spacing: FuelTheme.Spacing.sm) {
                if let savings = plan.savings {
                    Text(savings)
                        .font(FuelTheme.Typography.caption2)
                        .foregroundStyle(.white)
                        .padding(.horizontal, FuelTheme.Spacing.sm)
                        .padding(.vertical, FuelTheme.Spacing.xxs)
                        .background(Color.fuelGreen)
                        .clipShape(Capsule())
                }

                Text(plan.title)
                    .font(FuelTheme.Typography.headline)
                    .foregroundStyle(Color.fuelPrimaryText)

                Text(plan.price)
                    .font(FuelTheme.Typography.callout)
                    .foregroundStyle(Color.fuelSecondaryText)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, FuelTheme.Spacing.lg)
            .background(Color.fuelCardBackground)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))
            .overlay(
                RoundedRectangle(cornerRadius: FuelTheme.Radius.lg)
                    .stroke(selectedPlan == plan ? Color.fuelGreen : Color.clear, lineWidth: 2)
            )
        }
    }
}

#Preview {
    PaywallView()
        .environment(OnboardingViewModel())
}
