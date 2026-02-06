import Foundation
import StoreKit

/// Type alias to disambiguate from StoreKit's SubscriptionStatus
typealias AppSubscriptionStatus = SubscriptionStatus

protocol SubscriptionServiceProtocol {
    var currentStatus: AppSubscriptionStatus { get async }
    var availableProducts: [Product] { get async throws }

    func purchase(_ product: Product) async throws -> AppSubscriptionStatus
    func restorePurchases() async throws -> AppSubscriptionStatus
}

final class SubscriptionService: SubscriptionServiceProtocol {
    private let productIds = [
        "com.fuel.app.premium.monthly",
        "com.fuel.app.premium.yearly",
    ]

    var currentStatus: AppSubscriptionStatus {
        get async {
            for await result in Transaction.currentEntitlements {
                if case .verified(let transaction) = result {
                    if transaction.revocationDate == nil {
                        return .premium
                    }
                }
            }
            return .free
        }
    }

    var availableProducts: [Product] {
        get async throws {
            try await Product.products(for: Set(productIds))
        }
    }

    func purchase(_ product: Product) async throws -> AppSubscriptionStatus {
        let result = try await product.purchase()

        switch result {
        case .success(let verification):
            if case .verified(let transaction) = verification {
                await transaction.finish()
                return .premium
            }
            return .free
        case .userCancelled:
            return .free
        case .pending:
            return .free
        @unknown default:
            return .free
        }
    }

    func restorePurchases() async throws -> AppSubscriptionStatus {
        try await AppStore.sync()
        return await currentStatus
    }
}

// MARK: - Mock

final class MockSubscriptionService: SubscriptionServiceProtocol {
    var mockStatus: AppSubscriptionStatus = .free

    var currentStatus: AppSubscriptionStatus {
        get async { mockStatus }
    }

    var availableProducts: [Product] {
        get async throws { [] }
    }

    func purchase(_ product: Product) async throws -> AppSubscriptionStatus {
        try await Task.sleep(for: .seconds(1))
        mockStatus = .premium
        return .premium
    }

    func restorePurchases() async throws -> AppSubscriptionStatus {
        try await Task.sleep(for: .seconds(1))
        return mockStatus
    }
}
