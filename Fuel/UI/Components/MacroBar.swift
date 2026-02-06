import SwiftUI

struct MacroBar: View {
    let label: String
    let current: Double
    let target: Double
    let unit: String
    let color: Color

    private var progress: Double {
        guard target > 0 else { return 0 }
        return min(current / target, 1.0)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: FuelTheme.Spacing.xs) {
            HStack {
                Text(label)
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(Color.fuelSecondaryText)

                Spacer()

                Text("\(Int(current))/\(Int(target))\(unit)")
                    .font(FuelTheme.Typography.macroNumber)
                    .foregroundStyle(Color.fuelPrimaryText)
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: FuelTheme.Radius.full)
                        .fill(color.opacity(0.15))
                        .frame(height: 8)

                    RoundedRectangle(cornerRadius: FuelTheme.Radius.full)
                        .fill(color)
                        .frame(width: geo.size.width * progress, height: 8)
                        .animation(FuelTheme.Animation.smooth, value: progress)
                }
            }
            .frame(height: 8)
        }
    }
}

struct MacroBarRow: View {
    let calories: (current: Double, target: Double)
    let protein: (current: Double, target: Double)
    let carbs: (current: Double, target: Double)
    let fat: (current: Double, target: Double)

    var body: some View {
        HStack(spacing: FuelTheme.Spacing.lg) {
            MacroBar(
                label: "Protein",
                current: protein.current,
                target: protein.target,
                unit: "g",
                color: .macroProtein
            )

            MacroBar(
                label: "Carbs",
                current: carbs.current,
                target: carbs.target,
                unit: "g",
                color: .macroCarbs
            )

            MacroBar(
                label: "Fat",
                current: fat.current,
                target: fat.target,
                unit: "g",
                color: .macroFat
            )
        }
    }
}

#Preview {
    VStack(spacing: 24) {
        MacroBar(label: "Protein", current: 85, target: 150, unit: "g", color: .macroProtein)
        MacroBar(label: "Carbs", current: 200, target: 250, unit: "g", color: .macroCarbs)
        MacroBar(label: "Fat", current: 40, target: 65, unit: "g", color: .macroFat)

        MacroBarRow(
            calories: (1200, 2000),
            protein: (85, 150),
            carbs: (200, 250),
            fat: (40, 65)
        )
    }
    .padding()
}
