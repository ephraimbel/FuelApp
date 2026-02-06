import SwiftUI

struct GoalProgressCard: View {
    let currentWeight: Double
    let goalWeight: Double
    let progress: Double

    var body: some View {
        VStack(spacing: FuelTheme.Spacing.lg) {
            HStack {
                Text("Goal Progress")
                    .font(FuelTheme.Typography.headline)
                    .foregroundStyle(Color.fuelPrimaryText)
                Spacer()
                Text("\(Int(progress * 100))%")
                    .font(FuelTheme.Typography.macroNumber)
                    .foregroundStyle(Color.fuelGreen)
            }

            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: FuelTheme.Radius.full)
                        .fill(Color.fuelGreen.opacity(0.15))
                        .frame(height: 12)

                    RoundedRectangle(cornerRadius: FuelTheme.Radius.full)
                        .fill(Color.fuelGreenGradient)
                        .frame(width: geo.size.width * progress, height: 12)
                        .animation(FuelTheme.Animation.smooth, value: progress)
                }
            }
            .frame(height: 12)

            // Labels
            HStack {
                VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                    Text("Current")
                        .font(FuelTheme.Typography.caption2)
                        .foregroundStyle(Color.fuelSecondaryText)
                    Text("\(currentWeight, specifier: "%.1f") kg")
                        .font(FuelTheme.Typography.macroNumber)
                        .foregroundStyle(Color.fuelPrimaryText)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: FuelTheme.Spacing.xxs) {
                    Text("Goal")
                        .font(FuelTheme.Typography.caption2)
                        .foregroundStyle(Color.fuelSecondaryText)
                    Text("\(goalWeight, specifier: "%.1f") kg")
                        .font(FuelTheme.Typography.macroNumber)
                        .foregroundStyle(Color.fuelGreen)
                }
            }
        }
        .padding(FuelTheme.Spacing.lg)
        .background(Color.fuelCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
    }
}

#Preview {
    GoalProgressCard(currentWeight: 75.5, goalWeight: 70.0, progress: 0.55)
        .padding()
}
