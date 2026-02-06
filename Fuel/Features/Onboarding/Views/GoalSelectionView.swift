import SwiftUI

struct GoalSelectionView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    var body: some View {
        @Bindable var viewModel = viewModel

        VStack(spacing: 0) {
            Spacer()
                .frame(height: FuelTheme.Spacing.xxxl)

            // Header
            VStack(spacing: FuelTheme.Spacing.sm) {
                Text("What's your goal?")
                    .font(FuelTheme.Typography.largeTitle)
                    .foregroundStyle(Color.fuelPrimaryText)
                    .fadeIn(delay: 0.1)

                Text("We'll customize your plan accordingly")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .fadeIn(delay: 0.2)
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)

            Spacer()
                .frame(height: FuelTheme.Spacing.xxxl)

            // Goal options
            VStack(spacing: FuelTheme.Spacing.md) {
                SelectionCard(
                    title: "Lose Weight",
                    subtitle: "Reduce body fat and feel lighter",
                    icon: "arrow.down.circle",
                    isSelected: viewModel.data.weightGoal == .lose
                ) {
                    viewModel.data.weightGoal = .lose
                }
                .fadeIn(delay: 0.3)

                SelectionCard(
                    title: "Maintain Weight",
                    subtitle: "Stay at your current weight",
                    icon: "equal.circle",
                    isSelected: viewModel.data.weightGoal == .maintain
                ) {
                    viewModel.data.weightGoal = .maintain
                }
                .fadeIn(delay: 0.4)

                SelectionCard(
                    title: "Gain Weight",
                    subtitle: "Build muscle and gain mass",
                    icon: "arrow.up.circle",
                    isSelected: viewModel.data.weightGoal == .gain
                ) {
                    viewModel.data.weightGoal = .gain
                }
                .fadeIn(delay: 0.5)
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)

            Spacer()

            // CTA
            PrimaryButton(title: "Continue") {
                viewModel.nextStep()
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)
            .fadeIn(delay: 0.6)

            Spacer()
                .frame(height: FuelTheme.Spacing.xxl)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.fuelBackground)
    }
}

#Preview {
    GoalSelectionView()
        .environment(OnboardingViewModel())
}
