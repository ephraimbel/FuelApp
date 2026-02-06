import Foundation
import SwiftData

@Model
final class DailySummary {
    var id: UUID
    var date: Date
    var totalCalories: Int
    var totalProteinGrams: Double
    var totalCarbsGrams: Double
    var totalFatGrams: Double
    var mealCount: Int
    var calorieTarget: Int
    var proteinTarget: Int
    var carbsTarget: Int
    var fatTarget: Int

    init(
        id: UUID = UUID(),
        date: Date = .now,
        totalCalories: Int = 0,
        totalProteinGrams: Double = 0,
        totalCarbsGrams: Double = 0,
        totalFatGrams: Double = 0,
        mealCount: Int = 0,
        calorieTarget: Int = 2000,
        proteinTarget: Int = 150,
        carbsTarget: Int = 250,
        fatTarget: Int = 65
    ) {
        self.id = id
        self.date = date
        self.totalCalories = totalCalories
        self.totalProteinGrams = totalProteinGrams
        self.totalCarbsGrams = totalCarbsGrams
        self.totalFatGrams = totalFatGrams
        self.mealCount = mealCount
        self.calorieTarget = calorieTarget
        self.proteinTarget = proteinTarget
        self.carbsTarget = carbsTarget
        self.fatTarget = fatTarget
    }

    var calorieProgress: Double {
        guard calorieTarget > 0 else { return 0 }
        return min(Double(totalCalories) / Double(calorieTarget), 1.0)
    }

    var remainingCalories: Int {
        max(calorieTarget - totalCalories, 0)
    }
}
