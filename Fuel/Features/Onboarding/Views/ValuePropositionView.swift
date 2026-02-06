import SwiftUI

struct ValuePropositionView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    var body: some View {
        VStack(spacing: 0) {
            Spacer()
                .frame(height: FuelTheme.Spacing.xxxl)

            // Header
            VStack(spacing: FuelTheme.Spacing.sm) {
                Text("Why Fuel?")
                    .font(FuelTheme.Typography.largeTitle)
                    .foregroundStyle(Color.fuelPrimaryText)
                    .fadeIn(delay: 0.1)

                Text("Everything you need to reach your goals")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .fadeIn(delay: 0.2)
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)

            Spacer()
                .frame(height: FuelTheme.Spacing.xxxl)

            // Feature cards
            VStack(spacing: FuelTheme.Spacing.lg) {
                FeatureCard(
                    icon: "camera.fill",
                    title: "AI-Powered Scanning",
                    subtitle: "Snap a photo and let AI identify calories and macros instantly"
                )
                .fadeIn(delay: 0.3)

                FeatureCard(
                    icon: "chart.bar.fill",
                    title: "Effortless Tracking",
                    subtitle: "Log meals in seconds with smart suggestions and quick add"
                )
                .fadeIn(delay: 0.45)

                FeatureCard(
                    icon: "target",
                    title: "Personalized Goals",
                    subtitle: "Get a custom plan based on your body, lifestyle, and targets"
                )
                .fadeIn(delay: 0.6)
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)

            Spacer()

            // CTA
            PrimaryButton(title: "Continue") {
                viewModel.nextStep()
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)
            .fadeIn(delay: 0.75)

            Spacer()
                .frame(height: FuelTheme.Spacing.xxl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.fuelBackground)
    }
}

// MARK: - Feature Card

private struct FeatureCard: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: FuelTheme.Spacing.lg) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundStyle(Color.fuelGreen)
                .frame(width: 48, height: 48)
                .background(Color.fuelGreen.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))

            VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                Text(title)
                    .font(FuelTheme.Typography.headline)
                    .foregroundStyle(Color.fuelPrimaryText)

                Text(subtitle)
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .lineLimit(2)
            }

            Spacer()
        }
        .padding(FuelTheme.Spacing.lg)
        .background(Color.fuelCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))
        .fuelShadow(FuelTheme.Shadow.sm)
    }
}

#Preview {
    ValuePropositionView()
        .environment(OnboardingViewModel())
}
