import SwiftUI
import SwiftData

@Observable
final class ScanResultViewModel {
    private let aiService: AIServiceProtocol
    private var dataService: DataService?

    var analysisResult: FoodAnalysisResult?
    var isAnalyzing = false
    var error: String?
    var portionMultiplier: Double = 1.0
    var selectedMealType: MealType = .suggested()
    var isSaved = false

    var adjustedCalories: Int {
        guard let result = analysisResult else { return 0 }
        return Int(Double(result.calories) * portionMultiplier)
    }

    var adjustedProtein: Double {
        guard let result = analysisResult else { return 0 }
        return result.proteinGrams * portionMultiplier
    }

    var adjustedCarbs: Double {
        guard let result = analysisResult else { return 0 }
        return result.carbsGrams * portionMultiplier
    }

    var adjustedFat: Double {
        guard let result = analysisResult else { return 0 }
        return result.fatGrams * portionMultiplier
    }

    init(aiService: AIServiceProtocol = MockAIService()) {
        self.aiService = aiService
    }

    func setup(modelContext: ModelContext) {
        self.dataService = DataService(modelContext: modelContext)
    }

    func analyzeImage(_ image: UIImage) async {
        isAnalyzing = true
        error = nil

        do {
            let result = try await aiService.analyzeFood(image: image)
            await MainActor.run {
                self.analysisResult = result
                self.isAnalyzing = false
            }
        } catch {
            await MainActor.run {
                self.error = error.localizedDescription
                self.isAnalyzing = false
            }
        }
    }

    func saveMeal(imageData: Data?) {
        guard let result = analysisResult, let dataService else { return }

        let entry = MealEntry(
            name: result.name,
            mealType: selectedMealType,
            source: .aiScan,
            calories: result.calories,
            proteinGrams: result.proteinGrams,
            carbsGrams: result.carbsGrams,
            fatGrams: result.fatGrams,
            fiberGrams: result.fiberGrams,
            portionMultiplier: portionMultiplier,
            imageData: imageData
        )

        dataService.addMealEntry(entry)
        HapticManager.shared.success()
        isSaved = true
    }

    func incrementPortion() {
        portionMultiplier = min(portionMultiplier + 0.25, 5.0)
        HapticManager.shared.light()
    }

    func decrementPortion() {
        portionMultiplier = max(portionMultiplier - 0.25, 0.25)
        HapticManager.shared.light()
    }
}
