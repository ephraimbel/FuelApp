import SwiftUI

struct StreakBadge: View {
    let streakCount: Int

    var body: some View {
        HStack(spacing: FuelTheme.Spacing.xs) {
            Image(systemName: "flame.fill")
                .font(.system(size: 14, weight: .semibold))

            Text("\(streakCount) day streak")
                .font(FuelTheme.Typography.caption1)
                .fontWeight(.semibold)
        }
        .foregroundStyle(streakCount > 0 ? Color.streakOrange : Color.fuelTertiaryText)
        .padding(.horizontal, FuelTheme.Spacing.md)
        .padding(.vertical, FuelTheme.Spacing.sm)
        .background(
            Capsule()
                .fill(streakCount > 0 ? Color.streakAmber.opacity(0.15) : Color.fuelSecondaryBackground)
        )
    }
}

#Preview {
    VStack(spacing: 12) {
        StreakBadge(streakCount: 7)
        StreakBadge(streakCount: 0)
        StreakBadge(streakCount: 30)
    }
}
