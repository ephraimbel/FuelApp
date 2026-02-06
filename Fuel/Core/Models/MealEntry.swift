import Foundation
import SwiftData

enum MealType: String, Codable, CaseIterable {
    case breakfast
    case lunch
    case dinner
    case snack

    var displayName: String {
        switch self {
        case .breakfast: return "Breakfast"
        case .lunch: return "Lunch"
        case .dinner: return "Dinner"
        case .snack: return "Snack"
        }
    }

    var icon: String {
        switch self {
        case .breakfast: return "sunrise.fill"
        case .lunch: return "sun.max.fill"
        case .dinner: return "moon.fill"
        case .snack: return "leaf.fill"
        }
    }

    var suggestedForHour: ClosedRange<Int> {
        switch self {
        case .breakfast: return 5...10
        case .lunch: return 11...14
        case .dinner: return 17...21
        case .snack: return 0...23
        }
    }

    static func suggested(for date: Date = .now) -> MealType {
        let hour = Calendar.current.component(.hour, from: date)
        if (5...10).contains(hour) { return .breakfast }
        if (11...14).contains(hour) { return .lunch }
        if (17...21).contains(hour) { return .dinner }
        return .snack
    }
}

enum MealSource: String, Codable {
    case aiScan
    case manual
    case quickAdd
    case barcode
}

@Model
final class MealEntry {
    var id: UUID
    var name: String
    var mealType: MealType
    var source: MealSource
    var calories: Int
    var proteinGrams: Double
    var carbsGrams: Double
    var fatGrams: Double
    var fiberGrams: Double
    var portionMultiplier: Double
    var imageData: Data?
    var notes: String
    var loggedAt: Date
    var createdAt: Date

    init(
        id: UUID = UUID(),
        name: String = "",
        mealType: MealType = .snack,
        source: MealSource = .manual,
        calories: Int = 0,
        proteinGrams: Double = 0,
        carbsGrams: Double = 0,
        fatGrams: Double = 0,
        fiberGrams: Double = 0,
        portionMultiplier: Double = 1.0,
        imageData: Data? = nil,
        notes: String = "",
        loggedAt: Date = .now,
        createdAt: Date = .now
    ) {
        self.id = id
        self.name = name
        self.mealType = mealType
        self.source = source
        self.calories = calories
        self.proteinGrams = proteinGrams
        self.carbsGrams = carbsGrams
        self.fatGrams = fatGrams
        self.fiberGrams = fiberGrams
        self.portionMultiplier = portionMultiplier
        self.imageData = imageData
        self.notes = notes
        self.loggedAt = loggedAt
        self.createdAt = createdAt
    }

    var adjustedCalories: Int {
        Int(Double(calories) * portionMultiplier)
    }

    var adjustedProtein: Double {
        proteinGrams * portionMultiplier
    }

    var adjustedCarbs: Double {
        carbsGrams * portionMultiplier
    }

    var adjustedFat: Double {
        fatGrams * portionMultiplier
    }
}
