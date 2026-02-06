import SwiftUI

struct OnboardingProgressDots: View {
    let totalSteps: Int
    let currentStep: Int

    var body: some View {
        HStack(spacing: FuelTheme.Spacing.sm) {
            ForEach(0..<totalSteps, id: \.self) { index in
                Capsule()
                    .fill(index <= currentStep ? Color.fuelGreen : Color.fuelSeparator)
                    .frame(width: index == currentStep ? 24 : 8, height: 8)
                    .animation(FuelTheme.Animation.smooth, value: currentStep)
            }
        }
    }
}

#Preview {
    OnboardingProgressDots(totalSteps: 10, currentStep: 3)
}
