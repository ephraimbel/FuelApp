import SwiftUI

struct OnboardingContainerView: View {
    let onComplete: () -> Void

    @State private var viewModel = OnboardingViewModel()

    var body: some View {
        VStack(spacing: 0) {
            // Progress dots (hidden on welcome screen)
            if viewModel.currentStep > 0 {
                HStack {
                    if viewModel.currentStep > 1 {
                        Button {
                            viewModel.previousStep()
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(Color.fuelPrimaryText)
                                .frame(width: 44, height: 44)
                        }
                    } else {
                        Spacer().frame(width: 44)
                    }

                    Spacer()

                    OnboardingProgressDots(
                        totalSteps: viewModel.totalSteps,
                        currentStep: viewModel.currentStep
                    )

                    Spacer()
                    Spacer().frame(width: 44)
                }
                .padding(.horizontal, FuelTheme.Spacing.md)
                .padding(.top, FuelTheme.Spacing.sm)
            }

            // Screen content
            TabView(selection: $viewModel.currentStep) {
                WelcomeView()
                    .tag(0)

                ValuePropositionView()
                    .tag(1)

                GoalSelectionView()
                    .tag(2)

                PersonalDetailsView()
                    .tag(3)

                ActivityLevelView()
                    .tag(4)

                GoalWeightView()
                    .tag(5)

                PlanRevealView()
                    .tag(6)

                PaywallView()
                    .tag(7)

                AccountCreationView()
                    .tag(8)

                PermissionsView(onComplete: onComplete)
                    .tag(9)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(FuelTheme.Animation.smooth, value: viewModel.currentStep)
        }
        .background(Color.fuelBackground)
        .environment(viewModel)
    }
}

#Preview {
    OnboardingContainerView {}
}
