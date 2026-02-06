import SwiftUI

enum Route: Hashable {
    case mealDetail(id: UUID)
    case profileEditor
    case goalEditor
    case reminderSettings
    case subscription
    case customMealCreation
    case weightLog
}

@Observable
final class NavigationRouter {
    var path = NavigationPath()

    func navigate(to route: Route) {
        path.append(route)
    }

    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path = NavigationPath()
    }
}
