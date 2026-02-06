import SwiftUI
import SwiftData

struct GoalEditorView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var weightGoal: WeightGoal = .maintain
    @State private var calorieTarget: Int = 2000
    @State private var proteinTarget: Int = 150
    @State private var carbsTarget: Int = 250
    @State private var fatTarget: Int = 65
    @State private var goalWeightKg: Double = 70
    @State private var useAutoCalculation = true

    var body: some View {
        Form {
            Section("Weight Goal") {
                Picker("Goal", selection: $weightGoal) {
                    ForEach(WeightGoal.allCases, id: \.self) { goal in
                        Text(goal.displayName).tag(goal)
                    }
                }

                HStack {
                    Text("Target Weight")
                    Spacer()
                    TextField("70", value: $goalWeightKg, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 80)
                    Text("kg")
                        .foregroundStyle(Color.fuelSecondaryText)
                }
            }

            Section("Daily Targets") {
                Toggle("Auto-calculate from profile", isOn: $useAutoCalculation)

                if useAutoCalculation {
                    Text("Targets are calculated based on your profile and weight goal")
                        .font(FuelTheme.Typography.caption1)
                        .foregroundStyle(Color.fuelSecondaryText)
                } else {
                    HStack {
                        Text("Calories")
                        Spacer()
                        TextField("2000", value: $calorieTarget, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("kcal")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }

                    HStack {
                        Text("Protein")
                        Spacer()
                        TextField("150", value: $proteinTarget, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("g")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }

                    HStack {
                        Text("Carbs")
                        Spacer()
                        TextField("250", value: $carbsTarget, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("g")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }

                    HStack {
                        Text("Fat")
                        Spacer()
                        TextField("65", value: $fatTarget, format: .number)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                        Text("g")
                            .foregroundStyle(Color.fuelSecondaryText)
                    }
                }
            }
        }
        .navigationTitle("Goals")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    saveGoals()
                }
                .fontWeight(.semibold)
            }
        }
        .onAppear {
            loadGoals()
        }
        .onChange(of: weightGoal) {
            if useAutoCalculation { recalculate() }
        }
        .onChange(of: useAutoCalculation) {
            if useAutoCalculation { recalculate() }
        }
    }

    private func loadGoals() {
        let dataService = DataService(modelContext: modelContext)
        if let profile = dataService.getProfile() {
            weightGoal = profile.weightGoal
            goalWeightKg = profile.goalWeightKg
            calorieTarget = profile.dailyCalorieTarget
            proteinTarget = profile.proteinTargetGrams
            carbsTarget = profile.carbsTargetGrams
            fatTarget = profile.fatTargetGrams
        }
    }

    private func recalculate() {
        let dataService = DataService(modelContext: modelContext)
        guard let profile = dataService.getProfile() else { return }

        let calc = TDEECalculator()
        let age = Calendar.current.dateComponents([.year], from: profile.birthDate, to: .now).year ?? 25
        let tdee = calc.calculateTDEE(
            sex: profile.biologicalSex,
            weightKg: profile.currentWeightKg,
            heightCm: profile.heightCm,
            age: age,
            activityLevel: profile.activityLevel
        )
        let targets = calc.macroTargets(tdee: tdee, goal: weightGoal)
        calorieTarget = targets.calories
        proteinTarget = targets.protein
        carbsTarget = targets.carbs
        fatTarget = targets.fat
    }

    private func saveGoals() {
        let dataService = DataService(modelContext: modelContext)
        if let profile = dataService.getProfile() {
            profile.weightGoal = weightGoal
            profile.goalWeightKg = goalWeightKg
            profile.dailyCalorieTarget = calorieTarget
            profile.proteinTargetGrams = proteinTarget
            profile.carbsTargetGrams = carbsTarget
            profile.fatTargetGrams = fatTarget
            try? modelContext.save()
        }
        HapticManager.shared.success()
        dismiss()
    }
}
