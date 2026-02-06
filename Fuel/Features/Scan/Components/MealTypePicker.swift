import SwiftUI

struct MealTypePicker: View {
    @Binding var selectedType: MealType

    var body: some View {
        HStack(spacing: FuelTheme.Spacing.sm) {
            ForEach(MealType.allCases, id: \.rawValue) { type in
                Button {
                    HapticManager.shared.selection()
                    withAnimation(FuelTheme.Animation.quick) {
                        selectedType = type
                    }
                } label: {
                    HStack(spacing: FuelTheme.Spacing.xs) {
                        Image(systemName: type.icon)
                            .font(.system(size: 12))

                        Text(type.displayName)
                            .font(FuelTheme.Typography.caption1)
                    }
                    .padding(.horizontal, FuelTheme.Spacing.md)
                    .padding(.vertical, FuelTheme.Spacing.sm)
                    .background(
                        selectedType == type
                            ? Color.fuelGreen
                            : Color.fuelSecondaryBackground
                    )
                    .foregroundStyle(selectedType == type ? .white : Color.fuelSecondaryText)
                    .clipShape(Capsule())
                }
            }
        }
    }
}

#Preview {
    MealTypePicker(selectedType: .constant(.lunch))
}
