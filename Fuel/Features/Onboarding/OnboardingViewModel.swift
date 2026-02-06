import SwiftUI

@Observable
final class OnboardingViewModel {
    var currentStep = 0
    var data = OnboardingData()
    var isTransitioning = false

    let totalSteps = 10

    var canProceed: Bool {
        switch currentStep {
        case 0, 1: return true // Welcome, Value Prop
        case 2: return true    // Goal selection (has default)
        case 3: return data.heightCm > 0 && data.currentWeightKg > 0
        case 4: return true    // Activity level (has default)
        case 5: return data.goalWeightKg > 0
        case 6: return true    // Plan reveal
        case 7: return true    // Paywall (can skip)
        case 8: return !data.displayName.isEmpty
        case 9: return true    // Permissions
        default: return true
        }
    }

    var progress: Double {
        Double(currentStep) / Double(totalSteps - 1)
    }

    func nextStep() {
        guard currentStep < totalSteps - 1 else { return }
        HapticManager.shared.light()
        withAnimation(FuelTheme.Animation.smooth) {
            currentStep += 1
        }
    }

    func previousStep() {
        guard currentStep > 0 else { return }
        HapticManager.shared.light()
        withAnimation(FuelTheme.Animation.smooth) {
            currentStep -= 1
        }
    }

    func goToStep(_ step: Int) {
        guard step >= 0, step < totalSteps else { return }
        withAnimation(FuelTheme.Animation.smooth) {
            currentStep = step
        }
    }

    // Computed plan values
    var calculatedTDEE: Double {
        let calc = TDEECalculator()
        return calc.calculateTDEE(
            sex: data.biologicalSex,
            weightKg: data.currentWeightKg,
            heightCm: data.heightCm,
            age: data.age,
            activityLevel: data.activityLevel
        )
    }

    var calculatedTargets: MacroTargets {
        let calc = TDEECalculator()
        return calc.macroTargets(tdee: calculatedTDEE, goal: data.weightGoal)
    }

    var weightDifference: Double {
        data.goalWeightKg - data.currentWeightKg
    }

    var estimatedWeeks: Int {
        let diff = abs(weightDifference)
        // ~0.5kg per week is healthy
        return max(Int(ceil(diff / 0.5)), 1)
    }
}
