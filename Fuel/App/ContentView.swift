import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var appState = AppState()
    @State private var router = NavigationRouter()
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        Group {
            if appState.showSplash {
                SplashView {
                    withAnimation(FuelTheme.Animation.smooth) {
                        appState.showSplash = false
                    }
                }
            } else if !appState.hasCompletedOnboarding {
                OnboardingContainerView {
                    withAnimation(FuelTheme.Animation.smooth) {
                        appState.completeOnboarding()
                    }
                }
                .environment(appState)
            } else {
                mainTabView
            }
        }
        .environment(appState)
        .environment(router)
    }

    private var mainTabView: some View {
        ZStack(alignment: .bottom) {
            TabContent(selectedTab: appState.selectedTab, router: router, modelContext: modelContext)

            CustomTabBar(selectedTab: $appState.selectedTab) {
                appState.showCamera = true
            }
        }
        .fullScreenCover(isPresented: $appState.showCamera) {
            CameraView()
                .environment(appState)
                .environment(router)
        }
    }
}

struct TabContent: View {
    let selectedTab: AppTab
    let router: NavigationRouter
    let modelContext: ModelContext

    var body: some View {
        NavigationStack(path: .constant(router.path)) {
            Group {
                switch selectedTab {
                case .dashboard:
                    DashboardView()
                case .meals:
                    MealsView()
                case .camera:
                    Color.clear // Handled by FAB
                case .progress:
                    ProgressTabView()
                case .settings:
                    SettingsView()
                }
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .mealDetail(let id):
                    MealDetailView(mealId: id)
                case .profileEditor:
                    ProfileEditorView()
                case .goalEditor:
                    GoalEditorView()
                case .reminderSettings:
                    ReminderSettingsView()
                case .subscription:
                    SubscriptionView()
                case .customMealCreation:
                    CustomMealCreationView()
                case .weightLog:
                    WeightLogSheet()
                }
            }
        }
    }
}

#Preview {
    ContentView()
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
