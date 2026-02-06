import SwiftUI

struct PlanRevealView: View {
    @Environment(OnboardingViewModel.self) private var viewModel
    @State private var showContent = false

    var body: some View {
        VStack(spacing: FuelTheme.Spacing.xxl) {
            Spacer()

            // Header
            VStack(spacing: FuelTheme.Spacing.sm) {
                Text("Your Personal Plan")
                    .font(FuelTheme.Typography.title1)
                    .foregroundStyle(Color.fuelPrimaryText)

                Text("Based on your details, here's what we recommend")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .multilineTextAlignment(.center)
            }
            .fadeIn()

            // Calorie target card
            if showContent {
                VStack(spacing: FuelTheme.Spacing.lg) {
                    // Daily calories
                    VStack(spacing: FuelTheme.Spacing.xs) {
                        Text("\(viewModel.calculatedTargets.calories)")
                            .font(.system(size: 56, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.fuelGreen)

                        Text("Daily Calories")
                            .font(FuelTheme.Typography.headline)
                            .foregroundStyle(Color.fuelSecondaryText)
                    }
                    .fadeIn(delay: 0.3)

                    // Macros
                    HStack(spacing: FuelTheme.Spacing.xl) {
                        macroItem(label: "Protein", grams: viewModel.calculatedTargets.protein, color: .macroProtein)
                        macroItem(label: "Carbs", grams: viewModel.calculatedTargets.carbs, color: .macroCarbs)
                        macroItem(label: "Fat", grams: viewModel.calculatedTargets.fat, color: .macroFat)
                    }
                    .fadeIn(delay: 0.5)
                }
                .padding(FuelTheme.Spacing.xl)
                .background(Color.fuelCardBackground)
                .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
                .fuelShadow(FuelTheme.Shadow.md)

                // Timeline
                VStack(alignment: .leading, spacing: 0) {
                    TimelineCard(
                        week: "Week 1-2",
                        description: "Build the tracking habit",
                        icon: "flame.fill",
                        isHighlighted: true
                    )
                    TimelineCard(
                        week: "Week 3-4",
                        description: "See initial progress",
                        icon: "chart.line.uptrend.xyaxis",
                        isHighlighted: false
                    )
                    TimelineCard(
                        week: "Month 2+",
                        description: "Reach your goal",
                        icon: "trophy.fill",
                        isHighlighted: false
                    )
                }
                .padding(FuelTheme.Spacing.lg)
                .background(Color.fuelCardBackground)
                .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
                .fadeIn(delay: 0.7)
            }

            Spacer()

            PrimaryButton(title: "Continue") {
                viewModel.nextStep()
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)
        }
        .padding(.horizontal, FuelTheme.Spacing.xl)
        .onAppear {
            withAnimation(FuelTheme.Animation.smooth.delay(0.2)) {
                showContent = true
            }
        }
    }

    private func macroItem(label: String, grams: Int, color: Color) -> some View {
        VStack(spacing: FuelTheme.Spacing.xs) {
            Text("\(grams)g")
                .font(FuelTheme.Typography.statNumber)
                .foregroundStyle(color)

            Text(label)
                .font(FuelTheme.Typography.caption1)
                .foregroundStyle(Color.fuelSecondaryText)
        }
    }
}

#Preview {
    PlanRevealView()
        .environment(OnboardingViewModel())
}
