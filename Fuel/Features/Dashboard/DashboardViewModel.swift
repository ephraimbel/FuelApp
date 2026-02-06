import SwiftUI
import SwiftData

@Observable
final class DashboardViewModel {
    private var dataService: DataService?

    var todaysMeals: [MealEntry] = []
    var caloriesConsumed: Int = 0
    var calorieTarget: Int = 2000
    var proteinConsumed: Double = 0
    var proteinTarget: Double = 150
    var carbsConsumed: Double = 0
    var carbsTarget: Double = 250
    var fatConsumed: Double = 0
    var fatTarget: Double = 65
    var currentStreak: Int = 0

    var greeting: String {
        let hour = Calendar.current.component(.hour, from: .now)
        switch hour {
        case 5..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        case 17..<21: return "Good evening"
        default: return "Good night"
        }
    }

    var userName: String = ""

    func setup(modelContext: ModelContext) {
        self.dataService = DataService(modelContext: modelContext)
        refresh()
    }

    func refresh() {
        guard let dataService else { return }

        todaysMeals = dataService.getMealEntries(for: .now)

        if let profile = dataService.getProfile() {
            calorieTarget = profile.dailyCalorieTarget
            proteinTarget = Double(profile.proteinTargetGrams)
            carbsTarget = Double(profile.carbsTargetGrams)
            fatTarget = Double(profile.fatTargetGrams)
        }

        caloriesConsumed = todaysMeals.reduce(0) { $0 + $1.adjustedCalories }
        proteinConsumed = todaysMeals.reduce(0) { $0 + $1.adjustedProtein }
        carbsConsumed = todaysMeals.reduce(0) { $0 + $1.adjustedCarbs }
        fatConsumed = todaysMeals.reduce(0) { $0 + $1.adjustedFat }

        let streak = dataService.getOrCreateStreak()
        currentStreak = streak.currentStreak

        let user = dataService.getOrCreateUser()
        userName = user.displayName
    }
}
