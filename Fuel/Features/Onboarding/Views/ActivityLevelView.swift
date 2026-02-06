import SwiftUI

struct ActivityLevelView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    private let levels: [(level: ActivityLevel, icon: String, description: String)] = [
        (.sedentary, "figure.seated", "Little or no exercise, desk job"),
        (.lightlyActive, "figure.walk", "Light exercise 1-3 days per week"),
        (.moderatelyActive, "figure.run", "Moderate exercise 3-5 days per week"),
        (.veryActive, "figure.run.circle", "Hard exercise 6-7 days per week"),
        (.extraActive, "figure.strengthtraining.traditional", "Very hard exercise, physical job, or training twice a day"),
    ]

    var body: some View {
        @Bindable var viewModel = viewModel

        VStack(spacing: 0) {
            Spacer()
                .frame(height: FuelTheme.Spacing.xxxl)

            // Header
            VStack(spacing: FuelTheme.Spacing.sm) {
                Text("How active are you?")
                    .font(FuelTheme.Typography.largeTitle)
                    .foregroundStyle(Color.fuelPrimaryText)
                    .fadeIn(delay: 0.1)

                Text("This affects your daily calorie target")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .fadeIn(delay: 0.2)
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)

            Spacer()
                .frame(height: FuelTheme.Spacing.xl)

            // Activity level options
            ScrollView {
                VStack(spacing: FuelTheme.Spacing.md) {
                    ForEach(Array(levels.enumerated()), id: \.offset) { index, item in
                        SelectionCard(
                            title: item.level.displayName,
                            subtitle: item.description,
                            icon: item.icon,
                            isSelected: viewModel.data.activityLevel == item.level
                        ) {
                            viewModel.data.activityLevel = item.level
                        }
                        .fadeIn(delay: 0.3 + Double(index) * 0.08)
                    }
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
            }

            Spacer()
                .frame(height: FuelTheme.Spacing.lg)

            // CTA
            PrimaryButton(title: "Continue") {
                viewModel.nextStep()
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)
            .fadeIn(delay: 0.7)

            Spacer()
                .frame(height: FuelTheme.Spacing.xxl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.fuelBackground)
    }
}

#Preview {
    ActivityLevelView()
        .environment(OnboardingViewModel())
}
