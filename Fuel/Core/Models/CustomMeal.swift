import Foundation
import SwiftData

@Model
final class CustomMeal {
    var id: UUID
    var name: String
    var calories: Int
    var proteinGrams: Double
    var carbsGrams: Double
    var fatGrams: Double
    var fiberGrams: Double
    var servingSize: String
    var isFavorite: Bool
    var timesUsed: Int
    var createdAt: Date

    init(
        id: UUID = UUID(),
        name: String = "",
        calories: Int = 0,
        proteinGrams: Double = 0,
        carbsGrams: Double = 0,
        fatGrams: Double = 0,
        fiberGrams: Double = 0,
        servingSize: String = "1 serving",
        isFavorite: Bool = false,
        timesUsed: Int = 0,
        createdAt: Date = .now
    ) {
        self.id = id
        self.name = name
        self.calories = calories
        self.proteinGrams = proteinGrams
        self.carbsGrams = carbsGrams
        self.fatGrams = fatGrams
        self.fiberGrams = fiberGrams
        self.servingSize = servingSize
        self.isFavorite = isFavorite
        self.timesUsed = timesUsed
        self.createdAt = createdAt
    }
}
