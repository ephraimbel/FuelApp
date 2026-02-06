import SwiftUI
import SwiftData

@Observable
final class SettingsViewModel {
    private var dataService: DataService?

    var profile: UserProfile?
    var user: User?
    var subscriptionStatus: SubscriptionStatus = .free

    func setup(modelContext: ModelContext) {
        self.dataService = DataService(modelContext: modelContext)
        refresh()
    }

    func refresh() {
        guard let dataService else { return }
        profile = dataService.getProfile()
        user = dataService.getOrCreateUser()
        subscriptionStatus = user?.subscriptionStatus ?? .free
    }

    func resetOnboarding() {
        UserDefaults.standard.set(false, forKey: "hasCompletedOnboarding")
    }
}
