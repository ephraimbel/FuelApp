import SwiftUI

struct SelectionCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: {
            HapticManager.shared.selection()
            action()
        }) {
            HStack(spacing: FuelTheme.Spacing.lg) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundStyle(isSelected ? Color.fuelGreen : Color.fuelSecondaryText)
                    .frame(width: 44, height: 44)
                    .background(
                        Circle()
                            .fill(isSelected ? Color.fuelGreen.opacity(0.12) : Color.fuelSecondaryBackground)
                    )

                VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                    Text(title)
                        .font(FuelTheme.Typography.headline)
                        .foregroundStyle(Color.fuelPrimaryText)

                    Text(subtitle)
                        .font(FuelTheme.Typography.caption1)
                        .foregroundStyle(Color.fuelSecondaryText)
                }

                Spacer()

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 24))
                    .foregroundStyle(isSelected ? Color.fuelGreen : Color.fuelSeparator)
            }
            .padding(FuelTheme.Spacing.lg)
            .background(Color.fuelCardBackground)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))
            .overlay(
                RoundedRectangle(cornerRadius: FuelTheme.Radius.lg)
                    .stroke(isSelected ? Color.fuelGreen : Color.clear, lineWidth: 2)
            )
            .fuelShadow(FuelTheme.Shadow.sm)
        }
        .buttonStyle(.plain)
        .scaleOnPress()
    }
}

#Preview {
    VStack(spacing: 12) {
        SelectionCard(title: "Lose Weight", subtitle: "Reduce body fat", icon: "arrow.down.circle", isSelected: true) {}
        SelectionCard(title: "Maintain", subtitle: "Stay where I am", icon: "equal.circle", isSelected: false) {}
    }
    .padding()
}
