import Foundation

struct OnboardingData {
    var weightGoal: WeightGoal = .maintain
    var biologicalSex: BiologicalSex = .other
    var birthDate: Date = Calendar.current.date(byAdding: .year, value: -25, to: .now) ?? .now
    var heightCm: Double = 170
    var currentWeightKg: Double = 70
    var goalWeightKg: Double = 70
    var activityLevel: ActivityLevel = .moderatelyActive
    var unitSystem: UnitSystem = .metric
    var displayName: String = ""
    var email: String = ""
    var notificationsEnabled: Bool = false

    var age: Int {
        Calendar.current.dateComponents([.year], from: birthDate, to: .now).year ?? 25
    }

    func toUserProfile() -> UserProfile {
        let calculator = TDEECalculator()
        let tdee = calculator.calculateTDEE(
            sex: biologicalSex,
            weightKg: currentWeightKg,
            heightCm: heightCm,
            age: age,
            activityLevel: activityLevel
        )
        let targets = calculator.macroTargets(tdee: tdee, goal: weightGoal)

        return UserProfile(
            biologicalSex: biologicalSex,
            birthDate: birthDate,
            heightCm: heightCm,
            currentWeightKg: currentWeightKg,
            goalWeightKg: goalWeightKg,
            activityLevel: activityLevel,
            unitSystem: unitSystem,
            weightGoal: weightGoal,
            dailyCalorieTarget: targets.calories,
            proteinTargetGrams: targets.protein,
            carbsTargetGrams: targets.carbs,
            fatTargetGrams: targets.fat
        )
    }
}
