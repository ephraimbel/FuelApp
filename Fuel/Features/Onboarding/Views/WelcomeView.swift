import SwiftUI

struct WelcomeView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Logo & tagline
            VStack(spacing: FuelTheme.Spacing.lg) {
                Text("Fuel")
                    .font(.system(size: 64, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.fuelGreenGradient)
                    .fadeIn(delay: 0.1)

                Text("Smart calorie tracking, powered by AI")
                    .font(FuelTheme.Typography.title3)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .multilineTextAlignment(.center)
                    .fadeIn(delay: 0.3)
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)

            Spacer()

            // Decorative animated elements
            HStack(spacing: FuelTheme.Spacing.xl) {
                featureIcon("camera.fill", delay: 0.5)
                featureIcon("chart.bar.fill", delay: 0.65)
                featureIcon("target", delay: 0.8)
            }
            .fadeIn(delay: 0.5)

            Spacer()

            // CTA
            PrimaryButton(title: "Get Started") {
                viewModel.nextStep()
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)
            .fadeIn(delay: 0.9)

            Spacer()
                .frame(height: FuelTheme.Spacing.xxl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.fuelBackground)
    }

    // MARK: - Subviews

    private func featureIcon(_ systemName: String, delay: Double) -> some View {
        Image(systemName: systemName)
            .font(.system(size: 28))
            .foregroundStyle(Color.fuelGreen)
            .frame(width: 60, height: 60)
            .background(Color.fuelGreen.opacity(0.12))
            .clipShape(Circle())
            .fadeIn(delay: delay)
    }
}

#Preview {
    WelcomeView()
        .environment(OnboardingViewModel())
}
