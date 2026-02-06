import SwiftUI

struct MealCard: View {
    let mealName: String
    let mealType: String
    let calories: Int
    let protein: Double
    let carbs: Double
    let fat: Double
    var imageData: Data? = nil
    var time: String = ""
    var onTap: (() -> Void)? = nil

    var body: some View {
        Button(action: { onTap?() }) {
            HStack(spacing: FuelTheme.Spacing.md) {
                // Meal image or placeholder
                mealImage
                    .frame(width: 56, height: 56)
                    .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))

                // Info
                VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                    Text(mealName)
                        .font(FuelTheme.Typography.headline)
                        .foregroundStyle(Color.fuelPrimaryText)
                        .lineLimit(1)

                    HStack(spacing: FuelTheme.Spacing.sm) {
                        Label(mealType, systemImage: mealTypeIcon)
                            .font(FuelTheme.Typography.caption1)
                            .foregroundStyle(Color.fuelSecondaryText)

                        if !time.isEmpty {
                            Text("·")
                                .foregroundStyle(Color.fuelTertiaryText)
                            Text(time)
                                .font(FuelTheme.Typography.caption1)
                                .foregroundStyle(Color.fuelSecondaryText)
                        }
                    }
                }

                Spacer()

                // Calories
                VStack(alignment: .trailing, spacing: FuelTheme.Spacing.xxs) {
                    Text("\(calories)")
                        .font(FuelTheme.Typography.statNumber)
                        .foregroundStyle(Color.fuelGreen)

                    Text("kcal")
                        .font(FuelTheme.Typography.caption2)
                        .foregroundStyle(Color.fuelSecondaryText)
                }
            }
            .padding(FuelTheme.Spacing.md)
            .background(Color.fuelCardBackground)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))
            .fuelShadow(FuelTheme.Shadow.sm)
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private var mealImage: some View {
        if let imageData, let uiImage = UIImage(data: imageData) {
            Image(uiImage: uiImage)
                .resizable()
                .aspectRatio(contentMode: .fill)
        } else {
            RoundedRectangle(cornerRadius: FuelTheme.Radius.md)
                .fill(Color.fuelGreen.opacity(0.12))
                .overlay {
                    Image(systemName: mealTypeIcon)
                        .font(.system(size: 20))
                        .foregroundStyle(Color.fuelGreen)
                }
        }
    }

    private var mealTypeIcon: String {
        switch mealType.lowercased() {
        case "breakfast": return "sunrise.fill"
        case "lunch": return "sun.max.fill"
        case "dinner": return "moon.fill"
        case "snack": return "leaf.fill"
        default: return "fork.knife"
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        MealCard(
            mealName: "Grilled Chicken Salad",
            mealType: "Lunch",
            calories: 450,
            protein: 35,
            carbs: 20,
            fat: 18,
            time: "12:30 PM"
        )
        MealCard(
            mealName: "Oatmeal with Berries",
            mealType: "Breakfast",
            calories: 320,
            protein: 12,
            carbs: 55,
            fat: 8,
            time: "8:00 AM"
        )
    }
    .padding()
}
