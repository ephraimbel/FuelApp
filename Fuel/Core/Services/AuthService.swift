import Foundation

struct AuthUser {
    let id: String
    let email: String
    let displayName: String
}

protocol AuthServiceProtocol {
    var currentUser: AuthUser? { get }
    var isAuthenticated: Bool { get }

    func signUp(email: String, password: String, displayName: String) async throws -> AuthUser
    func signIn(email: String, password: String) async throws -> AuthUser
    func signOut() throws
    func deleteAccount() async throws
}

enum AuthError: LocalizedError {
    case invalidCredentials
    case emailAlreadyInUse
    case weakPassword
    case networkError
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidCredentials: return "Invalid email or password."
        case .emailAlreadyInUse: return "This email is already registered."
        case .weakPassword: return "Password must be at least 8 characters."
        case .networkError: return "Network error. Please try again."
        case .unknown: return "An unexpected error occurred."
        }
    }
}

final class MockAuthService: AuthServiceProtocol {
    private(set) var currentUser: AuthUser?

    var isAuthenticated: Bool { currentUser != nil }

    func signUp(email: String, password: String, displayName: String) async throws -> AuthUser {
        try await Task.sleep(for: .seconds(1))

        guard password.count >= 8 else {
            throw AuthError.weakPassword
        }

        let user = AuthUser(
            id: UUID().uuidString,
            email: email,
            displayName: displayName
        )
        currentUser = user
        return user
    }

    func signIn(email: String, password: String) async throws -> AuthUser {
        try await Task.sleep(for: .seconds(1))

        let user = AuthUser(
            id: UUID().uuidString,
            email: email,
            displayName: email.components(separatedBy: "@").first ?? "User"
        )
        currentUser = user
        return user
    }

    func signOut() throws {
        currentUser = nil
    }

    func deleteAccount() async throws {
        try await Task.sleep(for: .seconds(0.5))
        currentUser = nil
    }
}
