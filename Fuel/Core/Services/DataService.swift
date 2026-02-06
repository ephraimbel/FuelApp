import Foundation
import SwiftData
import SwiftUI

@Observable
final class DataService {
    private var modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // MARK: - User

    func getOrCreateUser() -> User {
        let descriptor = FetchDescriptor<User>()
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let user = User()
        modelContext.insert(user)
        try? modelContext.save()
        return user
    }

    func updateUser(_ user: User) {
        try? modelContext.save()
    }

    // MARK: - User Profile

    func getProfile() -> UserProfile? {
        let descriptor = FetchDescriptor<UserProfile>()
        return try? modelContext.fetch(descriptor).first
    }

    func saveProfile(_ profile: UserProfile) {
        modelContext.insert(profile)
        try? modelContext.save()
    }

    // MARK: - Meal Entries

    func addMealEntry(_ entry: MealEntry) {
        modelContext.insert(entry)
        try? modelContext.save()
        updateDailySummary(for: entry.loggedAt)
        updateStreak(for: entry.loggedAt)
    }

    func deleteMealEntry(_ entry: MealEntry) {
        let date = entry.loggedAt
        modelContext.delete(entry)
        try? modelContext.save()
        updateDailySummary(for: date)
    }

    func getMealEntries(for date: Date) -> [MealEntry] {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!

        var descriptor = FetchDescriptor<MealEntry>(
            predicate: #Predicate<MealEntry> { entry in
                entry.loggedAt >= startOfDay && entry.loggedAt < endOfDay
            },
            sortBy: [SortDescriptor(\.loggedAt, order: .reverse)]
        )
        descriptor.fetchLimit = 100

        return (try? modelContext.fetch(descriptor)) ?? []
    }

    func getAllMealEntries(limit: Int = 100) -> [MealEntry] {
        var descriptor = FetchDescriptor<MealEntry>(
            sortBy: [SortDescriptor(\.loggedAt, order: .reverse)]
        )
        descriptor.fetchLimit = limit
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    // MARK: - Custom Meals

    func saveCustomMeal(_ meal: CustomMeal) {
        modelContext.insert(meal)
        try? modelContext.save()
    }

    func getCustomMeals() -> [CustomMeal] {
        let descriptor = FetchDescriptor<CustomMeal>(
            sortBy: [SortDescriptor(\.timesUsed, order: .reverse)]
        )
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    func deleteCustomMeal(_ meal: CustomMeal) {
        modelContext.delete(meal)
        try? modelContext.save()
    }

    // MARK: - Weight Entries

    func addWeightEntry(_ entry: WeightEntry) {
        modelContext.insert(entry)
        try? modelContext.save()
    }

    func getWeightEntries(limit: Int = 30) -> [WeightEntry] {
        var descriptor = FetchDescriptor<WeightEntry>(
            sortBy: [SortDescriptor(\.recordedAt, order: .reverse)]
        )
        descriptor.fetchLimit = limit
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    func deleteWeightEntry(_ entry: WeightEntry) {
        modelContext.delete(entry)
        try? modelContext.save()
    }

    // MARK: - Daily Summary

    func getDailySummary(for date: Date) -> DailySummary? {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!

        let descriptor = FetchDescriptor<DailySummary>(
            predicate: #Predicate<DailySummary> { summary in
                summary.date >= startOfDay && summary.date < endOfDay
            }
        )
        return try? modelContext.fetch(descriptor).first
    }

    func updateDailySummary(for date: Date) {
        let meals = getMealEntries(for: date)
        let profile = getProfile()

        let summary = getDailySummary(for: date) ?? {
            let s = DailySummary(date: Calendar.current.startOfDay(for: date))
            modelContext.insert(s)
            return s
        }()

        summary.totalCalories = meals.reduce(0) { $0 + $1.adjustedCalories }
        summary.totalProteinGrams = meals.reduce(0) { $0 + $1.adjustedProtein }
        summary.totalCarbsGrams = meals.reduce(0) { $0 + $1.adjustedCarbs }
        summary.totalFatGrams = meals.reduce(0) { $0 + $1.adjustedFat }
        summary.mealCount = meals.count
        summary.calorieTarget = profile?.dailyCalorieTarget ?? 2000
        summary.proteinTarget = profile?.proteinTargetGrams ?? 150
        summary.carbsTarget = profile?.carbsTargetGrams ?? 250
        summary.fatTarget = profile?.fatTargetGrams ?? 65

        try? modelContext.save()
    }

    // MARK: - Streak

    func getOrCreateStreak() -> StreakData {
        let descriptor = FetchDescriptor<StreakData>()
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let streak = StreakData()
        modelContext.insert(streak)
        try? modelContext.save()
        return streak
    }

    func updateStreak(for date: Date) {
        let streak = getOrCreateStreak()
        streak.updateStreak(for: date)
        try? modelContext.save()
    }
}
