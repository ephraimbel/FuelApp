import SwiftUI

struct TimelineCard: View {
    let week: String
    let description: String
    let icon: String
    let isHighlighted: Bool

    var body: some View {
        HStack(spacing: FuelTheme.Spacing.md) {
            // Timeline dot and line
            VStack(spacing: 0) {
                Circle()
                    .fill(isHighlighted ? Color.fuelGreen : Color.fuelSeparator)
                    .frame(width: 12, height: 12)

                Rectangle()
                    .fill(Color.fuelSeparator)
                    .frame(width: 2)
            }
            .frame(width: 12)

            // Content
            VStack(alignment: .leading, spacing: FuelTheme.Spacing.xs) {
                Text(week)
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(isHighlighted ? Color.fuelGreen : Color.fuelSecondaryText)
                    .textCase(.uppercase)

                HStack(spacing: FuelTheme.Spacing.sm) {
                    Image(systemName: icon)
                        .foregroundStyle(isHighlighted ? Color.fuelGreen : Color.fuelSecondaryText)

                    Text(description)
                        .font(FuelTheme.Typography.body)
                        .foregroundStyle(Color.fuelPrimaryText)
                }
            }
            .padding(.vertical, FuelTheme.Spacing.sm)

            Spacer()
        }
    }
}

#Preview {
    VStack(spacing: 0) {
        TimelineCard(week: "Week 1-2", description: "Build the habit", icon: "flame.fill", isHighlighted: true)
        TimelineCard(week: "Week 3-4", description: "See initial progress", icon: "chart.line.uptrend.xyaxis", isHighlighted: false)
        TimelineCard(week: "Month 2+", description: "Reach your goals", icon: "trophy.fill", isHighlighted: false)
    }
    .padding()
}
