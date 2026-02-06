import SwiftUI
import SwiftData

struct MealsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(NavigationRouter.self) private var router
    @State private var viewModel = MealsViewModel()
    @State private var showQuickAdd = false

    var body: some View {
        Group {
            if viewModel.mealGroups.isEmpty {
                emptyState
            } else {
                mealList
            }
        }
        .navigationTitle("Meals")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showQuickAdd = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .foregroundStyle(Color.fuelGreen)
                }
            }
        }
        .sheet(isPresented: $showQuickAdd) {
            QuickAddView()
        }
        .onAppear {
            viewModel.setup(modelContext: modelContext)
        }
        .refreshable {
            viewModel.refresh()
        }
    }

    private var mealList: some View {
        ScrollView {
            LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                ForEach(viewModel.mealGroups) { group in
                    Section {
                        ForEach(group.meals, id: \.id) { meal in
                            MealCard(
                                mealName: meal.name,
                                mealType: meal.mealType.displayName,
                                calories: meal.adjustedCalories,
                                protein: meal.adjustedProtein,
                                carbs: meal.adjustedCarbs,
                                fat: meal.adjustedFat,
                                imageData: meal.imageData,
                                time: meal.loggedAt.formatted(date: .omitted, time: .shortened)
                            ) {
                                router.navigate(to: .mealDetail(id: meal.id))
                            }
                            .padding(.horizontal, FuelTheme.Spacing.xl)
                            .padding(.vertical, FuelTheme.Spacing.xxs)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    viewModel.deleteMeal(meal)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    } header: {
                        DateSectionHeader(
                            date: group.date,
                            totalCalories: group.totalCalories,
                            mealCount: group.meals.count
                        )
                    }
                }
            }
            .padding(.bottom, FuelTheme.TabBar.height + FuelTheme.Spacing.xl)
        }
        .background(Color.fuelBackground)
    }

    private var emptyState: some View {
        VStack(spacing: FuelTheme.Spacing.xl) {
            Spacer()
            EmptyMealsView()
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .background(Color.fuelBackground)
    }
}

#Preview {
    NavigationStack {
        MealsView()
    }
    .environment(NavigationRouter())
    .modelContainer(for: [MealEntry.self])
}
