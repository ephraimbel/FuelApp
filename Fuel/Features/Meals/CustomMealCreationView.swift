import SwiftUI
import SwiftData

struct CustomMealCreationView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var name = ""
    @State private var calories = ""
    @State private var protein = ""
    @State private var carbs = ""
    @State private var fat = ""
    @State private var fiber = ""
    @State private var servingSize = "1 serving"
    @State private var isFavorite = false

    var isValid: Bool {
        !name.isEmpty && Int(calories) != nil && (Int(calories) ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Meal Info") {
                    TextField("Meal Name", text: $name)
                    TextField("Serving Size", text: $servingSize)
                    Toggle("Favorite", isOn: $isFavorite)
                }

                Section("Nutrition") {
                    HStack {
                        Text("Calories")
                        Spacer()
                        TextField("0", text: $calories)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("kcal")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }

                    HStack {
                        Text("Protein")
                        Spacer()
                        TextField("0", text: $protein)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("g")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }

                    HStack {
                        Text("Carbs")
                        Spacer()
                        TextField("0", text: $carbs)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("g")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }

                    HStack {
                        Text("Fat")
                        Spacer()
                        TextField("0", text: $fat)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("g")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }

                    HStack {
                        Text("Fiber")
                        Spacer()
                        TextField("0", text: $fiber)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("g")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }
                }
            }
            .navigationTitle("Create Custom Meal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        saveCustomMeal()
                    }
                    .fontWeight(.semibold)
                    .disabled(!isValid)
                }
            }
        }
    }

    private func saveCustomMeal() {
        let dataService = DataService(modelContext: modelContext)
        let meal = CustomMeal(
            name: name,
            calories: Int(calories) ?? 0,
            proteinGrams: Double(protein) ?? 0,
            carbsGrams: Double(carbs) ?? 0,
            fatGrams: Double(fat) ?? 0,
            fiberGrams: Double(fiber) ?? 0,
            servingSize: servingSize,
            isFavorite: isFavorite
        )
        dataService.saveCustomMeal(meal)
        HapticManager.shared.success()
        dismiss()
    }
}

#Preview {
    CustomMealCreationView()
        .modelContainer(for: [CustomMeal.self])
}
