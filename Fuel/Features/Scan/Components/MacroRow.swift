import SwiftUI

struct MacroRow: View {
    let calories: Int
    let protein: Double
    let carbs: Double
    let fat: Double

    var body: some View {
        HStack(spacing: FuelTheme.Spacing.xl) {
            macroItem(label: "Calories", value: "\(calories)", unit: "kcal", color: .macroCalories)
            macroItem(label: "Protein", value: String(format: "%.0f", protein), unit: "g", color: .macroProtein)
            macroItem(label: "Carbs", value: String(format: "%.0f", carbs), unit: "g", color: .macroCarbs)
            macroItem(label: "Fat", value: String(format: "%.0f", fat), unit: "g", color: .macroFat)
        }
    }

    private func macroItem(label: String, value: String, unit: String, color: Color) -> some View {
        VStack(spacing: FuelTheme.Spacing.xxs) {
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value)
                    .font(FuelTheme.Typography.statNumber)
                    .foregroundStyle(color)

                Text(unit)
                    .font(FuelTheme.Typography.caption2)
                    .foregroundStyle(color.opacity(0.7))
            }

            Text(label)
                .font(FuelTheme.Typography.caption2)
                .foregroundStyle(Color.fuelSecondaryText)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    MacroRow(calories: 450, protein: 35, carbs: 20, fat: 18)
        .padding()
}
