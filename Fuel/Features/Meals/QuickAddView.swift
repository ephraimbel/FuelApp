import SwiftUI
import SwiftData

struct QuickAddView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var name = ""
    @State private var calories = ""
    @State private var protein = ""
    @State private var carbs = ""
    @State private var fat = ""
    @State private var selectedMealType: MealType = .suggested()

    var isValid: Bool {
        !name.isEmpty && Int(calories) != nil && (Int(calories) ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: FuelTheme.Spacing.xl) {
                    // Meal type
                    MealTypePicker(selectedType: $selectedMealType)
                        .padding(.horizontal, FuelTheme.Spacing.xl)

                    // Name
                    inputField(title: "Food Name", placeholder: "e.g. Chicken breast", text: $name)

                    // Calories
                    inputField(title: "Calories", placeholder: "0", text: $calories, keyboard: .numberPad)

                    // Macros (optional)
                    VStack(alignment: .leading, spacing: FuelTheme.Spacing.sm) {
                        Text("Macros (optional)")
                            .font(FuelTheme.Typography.headline)
                            .foregroundStyle(Color.fuelPrimaryText)
                            .padding(.horizontal, FuelTheme.Spacing.xl)

                        HStack(spacing: FuelTheme.Spacing.md) {
                            miniInput(label: "Protein", unit: "g", text: $protein)
                            miniInput(label: "Carbs", unit: "g", text: $carbs)
                            miniInput(label: "Fat", unit: "g", text: $fat)
                        }
                        .padding(.horizontal, FuelTheme.Spacing.xl)
                    }
                }
                .padding(.top, FuelTheme.Spacing.xl)
            }
            .scrollDismissesKeyboard(.interactively)
            .background(Color.fuelBackground)
            .navigationTitle("Quick Add")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add") {
                        saveMeal()
                    }
                    .fontWeight(.semibold)
                    .disabled(!isValid)
                }
            }
        }
    }

    private func inputField(title: String, placeholder: String, text: Binding<String>, keyboard: UIKeyboardType = .default) -> some View {
        VStack(alignment: .leading, spacing: FuelTheme.Spacing.xs) {
            Text(title)
                .font(FuelTheme.Typography.headline)
                .foregroundStyle(Color.fuelPrimaryText)

            TextField(placeholder, text: text)
                .font(FuelTheme.Typography.body)
                .keyboardType(keyboard)
                .padding(FuelTheme.Spacing.md)
                .background(Color.fuelCardBackground)
                .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))
        }
        .padding(.horizontal, FuelTheme.Spacing.xl)
    }

    private func miniInput(label: String, unit: String, text: Binding<String>) -> some View {
        VStack(spacing: FuelTheme.Spacing.xxs) {
            Text(label)
                .font(FuelTheme.Typography.caption2)
                .foregroundStyle(Color.fuelSecondaryText)

            HStack(spacing: 2) {
                TextField("0", text: text)
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.center)
                    .font(FuelTheme.Typography.macroNumber)

                Text(unit)
                    .font(FuelTheme.Typography.caption2)
                    .foregroundStyle(Color.fuelSecondaryText)
            }
            .padding(FuelTheme.Spacing.sm)
            .background(Color.fuelCardBackground)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.sm))
        }
    }

    private func saveMeal() {
        let dataService = DataService(modelContext: modelContext)
        let entry = MealEntry(
            name: name,
            mealType: selectedMealType,
            source: .quickAdd,
            calories: Int(calories) ?? 0,
            proteinGrams: Double(protein) ?? 0,
            carbsGrams: Double(carbs) ?? 0,
            fatGrams: Double(fat) ?? 0
        )
        dataService.addMealEntry(entry)
        HapticManager.shared.success()
        dismiss()
    }
}

#Preview {
    QuickAddView()
        .modelContainer(for: [MealEntry.self])
}
