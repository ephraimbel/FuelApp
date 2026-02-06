import SwiftUI

struct EmptyMealsView: View {
    var onScanTap: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: FuelTheme.Spacing.lg) {
            Image(systemName: "camera.fill")
                .font(.system(size: 36))
                .foregroundStyle(Color.fuelGreen.opacity(0.5))
                .frame(width: 80, height: 80)
                .background(
                    Circle()
                        .fill(Color.fuelGreen.opacity(0.08))
                )

            VStack(spacing: FuelTheme.Spacing.xs) {
                Text("No meals logged yet")
                    .font(FuelTheme.Typography.headline)
                    .foregroundStyle(Color.fuelPrimaryText)

                Text("Scan your first meal to get started")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
            }

            if let onScanTap {
                PrimaryButton(title: "Scan Food", icon: "camera.fill") {
                    onScanTap()
                }
                .frame(width: 200)
            }
        }
        .padding(.vertical, FuelTheme.Spacing.xxxl)
    }
}

#Preview {
    EmptyMealsView {}
}
