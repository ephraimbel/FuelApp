import SwiftUI
import SwiftData

struct MealGroup: Identifiable {
    let id: Date
    let date: Date
    let meals: [MealEntry]

    var totalCalories: Int {
        meals.reduce(0) { $0 + $1.adjustedCalories }
    }
}

@Observable
final class MealsViewModel {
    private var dataService: DataService?

    var mealGroups: [MealGroup] = []
    var isLoading = false

    func setup(modelContext: ModelContext) {
        self.dataService = DataService(modelContext: modelContext)
        refresh()
    }

    func refresh() {
        guard let dataService else { return }
        isLoading = true

        let allMeals = dataService.getAllMealEntries(limit: 200)
        let calendar = Calendar.current

        let grouped = Dictionary(grouping: allMeals) { meal in
            calendar.startOfDay(for: meal.loggedAt)
        }

        mealGroups = grouped
            .map { MealGroup(id: $0.key, date: $0.key, meals: $0.value) }
            .sorted { $0.date > $1.date }

        isLoading = false
    }

    func deleteMeal(_ meal: MealEntry) {
        dataService?.deleteMealEntry(meal)
        HapticManager.shared.medium()
        refresh()
    }
}
