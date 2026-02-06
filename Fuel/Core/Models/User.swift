import Foundation
import SwiftData

enum SubscriptionStatus: String, Codable {
    case free
    case premium
    case trial
}

@Model
final class User {
    var id: UUID
    var email: String
    var displayName: String
    var subscriptionStatus: SubscriptionStatus
    var createdAt: Date
    @Relationship(deleteRule: .cascade) var profile: UserProfile?

    init(
        id: UUID = UUID(),
        email: String = "",
        displayName: String = "",
        subscriptionStatus: SubscriptionStatus = .free,
        createdAt: Date = .now
    ) {
        self.id = id
        self.email = email
        self.displayName = displayName
        self.subscriptionStatus = subscriptionStatus
        self.createdAt = createdAt
    }
}
