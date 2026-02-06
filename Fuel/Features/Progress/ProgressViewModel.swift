import SwiftUI
import SwiftData

@Observable
final class ProgressViewModel {
    private var dataService: DataService?

    var weightEntries: [WeightEntry] = []
    var currentWeight: Double = 0
    var goalWeight: Double = 0
    var startWeight: Double = 0
    var showWeightLog = false

    var weightChange: Double {
        guard let first = weightEntries.last, let latest = weightEntries.first else { return 0 }
        return latest.weightKg - first.weightKg
    }

    var goalProgress: Double {
        guard startWeight != goalWeight else { return 1.0 }
        let totalDiff = abs(goalWeight - startWeight)
        let currentDiff = abs(currentWeight - startWeight)
        guard totalDiff > 0 else { return 0 }
        return min(currentDiff / totalDiff, 1.0)
    }

    func setup(modelContext: ModelContext) {
        self.dataService = DataService(modelContext: modelContext)
        refresh()
    }

    func refresh() {
        guard let dataService else { return }

        weightEntries = dataService.getWeightEntries(limit: 30)
        currentWeight = weightEntries.first?.weightKg ?? 0

        if let profile = dataService.getProfile() {
            goalWeight = profile.goalWeightKg
            startWeight = profile.currentWeightKg
            if currentWeight == 0 {
                currentWeight = profile.currentWeightKg
            }
        }
    }

    func addWeight(_ weightKg: Double, note: String = "") {
        guard let dataService else { return }
        let entry = WeightEntry(weightKg: weightKg, note: note)
        dataService.addWeightEntry(entry)
        HapticManager.shared.success()
        refresh()
    }

    func deleteWeight(_ entry: WeightEntry) {
        dataService?.deleteWeightEntry(entry)
        HapticManager.shared.medium()
        refresh()
    }
}
