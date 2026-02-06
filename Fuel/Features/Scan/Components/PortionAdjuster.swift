import SwiftUI

struct PortionAdjuster: View {
    @Binding var multiplier: Double
    var onIncrement: () -> Void
    var onDecrement: () -> Void

    var body: some View {
        HStack(spacing: FuelTheme.Spacing.lg) {
            Text("Portion")
                .font(FuelTheme.Typography.headline)
                .foregroundStyle(Color.fuelPrimaryText)

            Spacer()

            HStack(spacing: FuelTheme.Spacing.md) {
                Button {
                    onDecrement()
                } label: {
                    Image(systemName: "minus.circle.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(multiplier <= 0.25 ? Color.fuelTertiaryText : Color.fuelGreen)
                }
                .disabled(multiplier <= 0.25)

                Text("\(multiplier, specifier: "%.2f")x")
                    .font(FuelTheme.Typography.statNumber)
                    .foregroundStyle(Color.fuelPrimaryText)
                    .frame(minWidth: 60)

                Button {
                    onIncrement()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(multiplier >= 5.0 ? Color.fuelTertiaryText : Color.fuelGreen)
                }
                .disabled(multiplier >= 5.0)
            }
        }
        .padding(FuelTheme.Spacing.lg)
        .background(Color.fuelCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))
    }
}

#Preview {
    PortionAdjuster(multiplier: .constant(1.0), onIncrement: {}, onDecrement: {})
        .padding()
}
