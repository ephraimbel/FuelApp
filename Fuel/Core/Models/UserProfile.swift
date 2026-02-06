import Foundation
import SwiftData

enum BiologicalSex: String, Codable, CaseIterable {
    case male
    case female
    case other
}

enum ActivityLevel: String, Codable, CaseIterable {
    case sedentary
    case lightlyActive
    case moderatelyActive
    case veryActive
    case extraActive

    var displayName: String {
        switch self {
        case .sedentary: return "Sedentary"
        case .lightlyActive: return "Lightly Active"
        case .moderatelyActive: return "Moderately Active"
        case .veryActive: return "Very Active"
        case .extraActive: return "Extra Active"
        }
    }

    var multiplier: Double {
        switch self {
        case .sedentary: return 1.2
        case .lightlyActive: return 1.375
        case .moderatelyActive: return 1.55
        case .veryActive: return 1.725
        case .extraActive: return 1.9
        }
    }
}

enum UnitSystem: String, Codable, CaseIterable {
    case metric
    case imperial
}

enum WeightGoal: String, Codable, CaseIterable {
    case lose
    case maintain
    case gain

    var displayName: String {
        switch self {
        case .lose: return "Lose Weight"
        case .maintain: return "Maintain Weight"
        case .gain: return "Gain Weight"
        }
    }
}

@Model
final class UserProfile {
    var id: UUID
    var biologicalSex: BiologicalSex
    var birthDate: Date
    var heightCm: Double
    var currentWeightKg: Double
    var goalWeightKg: Double
    var activityLevel: ActivityLevel
    var unitSystem: UnitSystem
    var weightGoal: WeightGoal
    var dailyCalorieTarget: Int
    var proteinTargetGrams: Int
    var carbsTargetGrams: Int
    var fatTargetGrams: Int

    @Relationship(inverse: \User.profile) var user: User?

    init(
        id: UUID = UUID(),
        biologicalSex: BiologicalSex = .other,
        birthDate: Date = Calendar.current.date(byAdding: .year, value: -25, to: .now) ?? .now,
        heightCm: Double = 170,
        currentWeightKg: Double = 70,
        goalWeightKg: Double = 70,
        activityLevel: ActivityLevel = .moderatelyActive,
        unitSystem: UnitSystem = .metric,
        weightGoal: WeightGoal = .maintain,
        dailyCalorieTarget: Int = 2000,
        proteinTargetGrams: Int = 150,
        carbsTargetGrams: Int = 250,
        fatTargetGrams: Int = 65
    ) {
        self.id = id
        self.biologicalSex = biologicalSex
        self.birthDate = birthDate
        self.heightCm = heightCm
        self.currentWeightKg = currentWeightKg
        self.goalWeightKg = goalWeightKg
        self.activityLevel = activityLevel
        self.unitSystem = unitSystem
        self.weightGoal = weightGoal
        self.dailyCalorieTarget = dailyCalorieTarget
        self.proteinTargetGrams = proteinTargetGrams
        self.carbsTargetGrams = carbsTargetGrams
        self.fatTargetGrams = fatTargetGrams
    }
}
