import SwiftUI

struct GoalWeightView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    @State private var weightString = ""
    @State private var useMetric = true

    var body: some View {
        @Bindable var viewModel = viewModel

        VStack(spacing: FuelTheme.Spacing.xxl) {
            Spacer()

            // Header
            VStack(spacing: FuelTheme.Spacing.sm) {
                Text("What's your goal weight?")
                    .font(FuelTheme.Typography.title1)
                    .foregroundStyle(Color.fuelPrimaryText)
                    .multilineTextAlignment(.center)

                Text("We'll create a plan to get you there safely")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
            }
            .fadeIn()

            // Weight input
            VStack(spacing: FuelTheme.Spacing.lg) {
                Picker("Unit", selection: $useMetric) {
                    Text("kg").tag(true)
                    Text("lbs").tag(false)
                }
                .pickerStyle(.segmented)
                .frame(width: 160)

                HStack(alignment: .firstTextBaseline, spacing: FuelTheme.Spacing.xs) {
                    TextField("0", text: $weightString)
                        .font(.system(size: 64, weight: .bold, design: .rounded))
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.center)
                        .frame(width: 200)
                        .onChange(of: weightString) { _, newValue in
                            if let weight = Double(newValue) {
                                viewModel.data.goalWeightKg = useMetric ? weight : weight / 2.20462
                            }
                        }

                    Text(useMetric ? "kg" : "lbs")
                        .font(FuelTheme.Typography.title2)
                        .foregroundStyle(Color.fuelSecondaryText)
                }

                // Difference indicator
                if viewModel.data.goalWeightKg > 0 {
                    let diff = viewModel.weightDifference
                    HStack(spacing: FuelTheme.Spacing.xs) {
                        Image(systemName: diff < 0 ? "arrow.down.circle.fill" : diff > 0 ? "arrow.up.circle.fill" : "equal.circle.fill")
                        Text(diff == 0 ? "Maintain current weight" : "\(abs(diff), specifier: "%.1f") kg \(diff < 0 ? "to lose" : "to gain")")
                    }
                    .font(FuelTheme.Typography.callout)
                    .foregroundStyle(Color.fuelGreen)
                    .padding(.horizontal, FuelTheme.Spacing.lg)
                    .padding(.vertical, FuelTheme.Spacing.sm)
                    .background(Color.fuelGreen.opacity(0.1))
                    .clipShape(Capsule())
                }
            }
            .fadeIn(delay: 0.2)

            Spacer()

            PrimaryButton(title: "Continue", isEnabled: viewModel.canProceed) {
                viewModel.nextStep()
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)
        }
        .padding(.horizontal, FuelTheme.Spacing.xl)
        .onAppear {
            let weight = useMetric ? viewModel.data.goalWeightKg : viewModel.data.goalWeightKg * 2.20462
            if weight > 0 {
                weightString = String(format: "%.0f", weight)
            }
        }
    }
}

#Preview {
    GoalWeightView()
        .environment(OnboardingViewModel())
}
