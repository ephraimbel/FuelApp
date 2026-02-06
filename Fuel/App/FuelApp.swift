import SwiftUI
import SwiftData

@main
struct FuelApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [
            User.self,
            UserProfile.self,
            MealEntry.self,
            CustomMeal.self,
            WeightEntry.self,
            DailySummary.self,
            StreakData.self,
        ])
    }
}
