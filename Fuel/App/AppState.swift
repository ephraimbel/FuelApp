import SwiftUI

enum AppTab: Int, CaseIterable {
    case dashboard
    case meals
    case camera
    case progress
    case settings

    var title: String {
        switch self {
        case .dashboard: return "Home"
        case .meals: return "Meals"
        case .camera: return "Scan"
        case .progress: return "Progress"
        case .settings: return "Settings"
        }
    }

    var icon: String {
        switch self {
        case .dashboard: return "house.fill"
        case .meals: return "fork.knife"
        case .camera: return "camera.fill"
        case .progress: return "chart.line.uptrend.xyaxis"
        case .settings: return "gearshape.fill"
        }
    }
}

@Observable
final class AppState {
    var selectedTab: AppTab = .dashboard
    var hasCompletedOnboarding: Bool {
        get { UserDefaults.standard.bool(forKey: "hasCompletedOnboarding") }
        set { UserDefaults.standard.set(newValue, forKey: "hasCompletedOnboarding") }
    }
    var showSplash = true
    var showCamera = false
    var isAuthenticated = false

    func completeOnboarding() {
        hasCompletedOnboarding = true
    }

    func resetOnboarding() {
        hasCompletedOnboarding = false
    }
}
