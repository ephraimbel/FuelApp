import SwiftUI

struct DateSectionHeader: View {
    let date: Date
    let totalCalories: Int
    let mealCount: Int

    private var dateLabel: String {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) {
            return "Today"
        } else if calendar.isDateInYesterday(date) {
            return "Yesterday"
        } else {
            return date.formatted(.dateTime.weekday(.wide).month(.abbreviated).day())
        }
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                Text(dateLabel)
                    .font(FuelTheme.Typography.headline)
                    .foregroundStyle(Color.fuelPrimaryText)

                Text("\(mealCount) meals")
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(Color.fuelSecondaryText)
            }

            Spacer()

            Text("\(totalCalories) kcal")
                .font(FuelTheme.Typography.macroNumber)
                .foregroundStyle(Color.fuelGreen)
        }
        .padding(.horizontal, FuelTheme.Spacing.xl)
        .padding(.vertical, FuelTheme.Spacing.sm)
        .background(Color.fuelBackground)
    }
}

#Preview {
    VStack(spacing: 0) {
        DateSectionHeader(date: .now, totalCalories: 1850, mealCount: 4)
        DateSectionHeader(date: Calendar.current.date(byAdding: .day, value: -1, to: .now)!, totalCalories: 2100, mealCount: 3)
    }
}
