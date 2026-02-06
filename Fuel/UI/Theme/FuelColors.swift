import SwiftUI
import UIKit

extension Color {

    // MARK: - Brand

    static let fuelGreen = Color(red: 0.20, green: 0.78, blue: 0.35)
    static let fuelGreenLight = Color(red: 0.40, green: 0.88, blue: 0.52)
    static let fuelGreenDark = Color(red: 0.10, green: 0.60, blue: 0.25)

    // MARK: - Macros

    static let macroProtein = Color(red: 0.35, green: 0.56, blue: 1.0)
    static let macroCarbs = Color(red: 1.0, green: 0.62, blue: 0.04)
    static let macroFat = Color(red: 0.93, green: 0.36, blue: 0.36)
    static let macroCalories = Color.fuelGreen

    // MARK: - Semantic

    static let fuelSuccess = Color(red: 0.20, green: 0.78, blue: 0.35)
    static let fuelWarning = Color(red: 1.0, green: 0.76, blue: 0.03)
    static let fuelError = Color(red: 0.93, green: 0.26, blue: 0.26)
    static let fuelInfo = Color(red: 0.35, green: 0.56, blue: 1.0)

    // MARK: - Streak

    static let streakAmber = Color(red: 1.0, green: 0.76, blue: 0.03)
    static let streakOrange = Color(red: 1.0, green: 0.55, blue: 0.0)

    // MARK: - Surfaces

    static let fuelBackground = Color(uiColor: .systemBackground)
    static let fuelSecondaryBackground = Color(uiColor: .secondarySystemBackground)
    static let fuelTertiaryBackground = Color(uiColor: .tertiarySystemBackground)
    static let fuelCardBackground = Color(uiColor: .secondarySystemBackground)
    static let fuelGroupedBackground = Color(uiColor: .systemGroupedBackground)

    // MARK: - Text

    static let fuelPrimaryText = Color(uiColor: .label)
    static let fuelSecondaryText = Color(uiColor: .secondaryLabel)
    static let fuelTertiaryText = Color(uiColor: .tertiaryLabel)

    // MARK: - Borders & Dividers

    static let fuelSeparator = Color(uiColor: .separator)
    static let fuelBorder = Color(uiColor: .opaqueSeparator)

    // MARK: - Gradients

    static var fuelGreenGradient: LinearGradient {
        LinearGradient(
            colors: [.fuelGreen, .fuelGreenLight],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    static var fuelStreakGradient: LinearGradient {
        LinearGradient(
            colors: [.streakAmber, .streakOrange],
            startPoint: .leading,
            endPoint: .trailing
        )
    }
}
