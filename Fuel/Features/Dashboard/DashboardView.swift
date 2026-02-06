import SwiftUI
import SwiftData

struct DashboardView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = DashboardViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: FuelTheme.Spacing.xl) {
                // Header
                header
                    .fadeIn()

                // Calorie ring
                CalorieRingView(
                    consumed: viewModel.caloriesConsumed,
                    target: viewModel.calorieTarget
                )
                .fadeIn(delay: 0.1)

                // Macro bars
                MacroBarRow(
                    calories: (Double(viewModel.caloriesConsumed), Double(viewModel.calorieTarget)),
                    protein: (viewModel.proteinConsumed, viewModel.proteinTarget),
                    carbs: (viewModel.carbsConsumed, viewModel.carbsTarget),
                    fat: (viewModel.fatConsumed, viewModel.fatTarget)
                )
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .fadeIn(delay: 0.2)

                // Today's meals
                mealsSection
                    .fadeIn(delay: 0.3)
            }
            .padding(.top, FuelTheme.Spacing.md)
            .padding(.bottom, FuelTheme.TabBar.height + FuelTheme.Spacing.xl)
        }
        .background(Color.fuelBackground)
        .refreshable {
            viewModel.refresh()
        }
        .onAppear {
            viewModel.setup(modelContext: modelContext)
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                Text(viewModel.greeting)
                    .font(FuelTheme.Typography.subheadline)
                    .foregroundStyle(Color.fuelSecondaryText)

                Text(viewModel.userName.isEmpty ? "Welcome" : viewModel.userName)
                    .font(FuelTheme.Typography.title1)
                    .foregroundStyle(Color.fuelPrimaryText)
            }

            Spacer()

            StreakBadge(streakCount: viewModel.currentStreak)
        }
        .padding(.horizontal, FuelTheme.Spacing.xl)
    }

    // MARK: - Meals Section

    private var mealsSection: some View {
        VStack(alignment: .leading, spacing: FuelTheme.Spacing.md) {
            HStack {
                Text("Today's Meals")
                    .font(FuelTheme.Typography.title3)
                    .foregroundStyle(Color.fuelPrimaryText)

                Spacer()

                if !viewModel.todaysMeals.isEmpty {
                    Text("\(viewModel.todaysMeals.count) meals")
                        .font(FuelTheme.Typography.caption1)
                        .foregroundStyle(Color.fuelSecondaryText)
                }
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)

            if viewModel.todaysMeals.isEmpty {
                EmptyMealsView {
                    appState.showCamera = true
                }
                .frame(maxWidth: .infinity)
            } else {
                LazyVStack(spacing: FuelTheme.Spacing.sm) {
                    ForEach(viewModel.todaysMeals, id: \.id) { meal in
                        MealCard(
                            mealName: meal.name,
                            mealType: meal.mealType.displayName,
                            calories: meal.adjustedCalories,
                            protein: meal.adjustedProtein,
                            carbs: meal.adjustedCarbs,
                            fat: meal.adjustedFat,
                            imageData: meal.imageData,
                            time: meal.loggedAt.formatted(date: .omitted, time: .shortened)
                        )
                    }
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
            }
        }
    }
}

#Preview {
    DashboardView()
        .environment(AppState())
        .modelContainer(for: [User.self, UserProfile.self, MealEntry.self, DailySummary.self, StreakData.self])
}
