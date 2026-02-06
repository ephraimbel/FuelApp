import Foundation
import UIKit

struct FoodAnalysisResult {
    let name: String
    let calories: Int
    let proteinGrams: Double
    let carbsGrams: Double
    let fatGrams: Double
    let fiberGrams: Double
    let servingDescription: String
    let confidence: Double
}

protocol AIServiceProtocol {
    func analyzeFood(image: UIImage) async throws -> FoodAnalysisResult
}

enum AIServiceError: LocalizedError {
    case invalidImage
    case networkError(Error)
    case invalidResponse
    case rateLimited
    case subscriptionRequired

    var errorDescription: String? {
        switch self {
        case .invalidImage: return "Could not process the image."
        case .networkError(let error): return "Network error: \(error.localizedDescription)"
        case .invalidResponse: return "Could not analyze the food."
        case .rateLimited: return "Too many requests. Please try again later."
        case .subscriptionRequired: return "Premium subscription required for AI scanning."
        }
    }
}

final class AIService: AIServiceProtocol {
    private let baseURL: String
    private let apiKey: String

    init(baseURL: String = "", apiKey: String = "") {
        self.baseURL = baseURL
        self.apiKey = apiKey
    }

    func analyzeFood(image: UIImage) async throws -> FoodAnalysisResult {
        guard let imageData = image.jpegData(compressionQuality: 0.8) else {
            throw AIServiceError.invalidImage
        }

        let base64Image = imageData.base64EncodedString()

        // API request to Vision model
        let requestBody: [String: Any] = [
            "image": base64Image,
            "model": "food-analysis-v1",
        ]

        guard let url = URL(string: "\(baseURL)/api/analyze") else {
            throw AIServiceError.invalidResponse
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.httpBody = try JSONSerialization.data(withJSONObject: requestBody)
        request.timeoutInterval = 30

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw AIServiceError.invalidResponse
        }

        switch httpResponse.statusCode {
        case 200:
            return try parseResponse(data)
        case 429:
            throw AIServiceError.rateLimited
        case 403:
            throw AIServiceError.subscriptionRequired
        default:
            throw AIServiceError.invalidResponse
        }
    }

    private func parseResponse(_ data: Data) throws -> FoodAnalysisResult {
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            throw AIServiceError.invalidResponse
        }

        return FoodAnalysisResult(
            name: json["name"] as? String ?? "Unknown Food",
            calories: json["calories"] as? Int ?? 0,
            proteinGrams: json["protein"] as? Double ?? 0,
            carbsGrams: json["carbs"] as? Double ?? 0,
            fatGrams: json["fat"] as? Double ?? 0,
            fiberGrams: json["fiber"] as? Double ?? 0,
            servingDescription: json["serving"] as? String ?? "1 serving",
            confidence: json["confidence"] as? Double ?? 0
        )
    }
}

// MARK: - Mock for Development

final class MockAIService: AIServiceProtocol {
    var mockDelay: TimeInterval = 2.0

    func analyzeFood(image: UIImage) async throws -> FoodAnalysisResult {
        try await Task.sleep(for: .seconds(mockDelay))

        let mockFoods: [FoodAnalysisResult] = [
            FoodAnalysisResult(
                name: "Grilled Chicken Salad",
                calories: 420,
                proteinGrams: 38,
                carbsGrams: 18,
                fatGrams: 22,
                fiberGrams: 5,
                servingDescription: "1 large bowl",
                confidence: 0.92
            ),
            FoodAnalysisResult(
                name: "Avocado Toast with Egg",
                calories: 380,
                proteinGrams: 16,
                carbsGrams: 32,
                fatGrams: 22,
                fiberGrams: 8,
                servingDescription: "2 slices",
                confidence: 0.88
            ),
            FoodAnalysisResult(
                name: "Oatmeal with Berries",
                calories: 310,
                proteinGrams: 10,
                carbsGrams: 52,
                fatGrams: 8,
                fiberGrams: 7,
                servingDescription: "1 bowl",
                confidence: 0.95
            ),
        ]

        return mockFoods.randomElement()!
    }
}
