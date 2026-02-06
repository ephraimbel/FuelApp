import Foundation

struct MacroTargets {
    let calories: Int
    let protein: Int
    let carbs: Int
    let fat: Int
}

struct TDEECalculator {

    /// Mifflin-St Jeor equation for BMR
    func calculateBMR(sex: BiologicalSex, weightKg: Double, heightCm: Double, age: Int) -> Double {
        switch sex {
        case .male:
            return (10 * weightKg) + (6.25 * heightCm) - (5 * Double(age)) + 5
        case .female:
            return (10 * weightKg) + (6.25 * heightCm) - (5 * Double(age)) - 161
        case .other:
            // Average of male and female formulas
            let male = (10 * weightKg) + (6.25 * heightCm) - (5 * Double(age)) + 5
            let female = (10 * weightKg) + (6.25 * heightCm) - (5 * Double(age)) - 161
            return (male + female) / 2.0
        }
    }

    /// TDEE = BMR × activity multiplier
    func calculateTDEE(sex: BiologicalSex, weightKg: Double, heightCm: Double, age: Int, activityLevel: ActivityLevel) -> Double {
        let bmr = calculateBMR(sex: sex, weightKg: weightKg, heightCm: heightCm, age: age)
        return bmr * activityLevel.multiplier
    }

    /// Macro targets based on TDEE and goal
    func macroTargets(tdee: Double, goal: WeightGoal) -> MacroTargets {
        let adjustedCalories: Int
        switch goal {
        case .lose:
            adjustedCalories = Int(tdee * 0.80) // 20% deficit
        case .maintain:
            adjustedCalories = Int(tdee)
        case .gain:
            adjustedCalories = Int(tdee * 1.15) // 15% surplus
        }

        // Macro split: 30% protein, 40% carbs, 30% fat
        let proteinCalories = Double(adjustedCalories) * 0.30
        let carbsCalories = Double(adjustedCalories) * 0.40
        let fatCalories = Double(adjustedCalories) * 0.30

        return MacroTargets(
            calories: adjustedCalories,
            protein: Int(proteinCalories / 4.0),  // 4 cal/g
            carbs: Int(carbsCalories / 4.0),       // 4 cal/g
            fat: Int(fatCalories / 9.0)            // 9 cal/g
        )
    }
}
