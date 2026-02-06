import Foundation
import SwiftData

@Model
final class WeightEntry {
    var id: UUID
    var weightKg: Double
    var note: String
    var recordedAt: Date

    init(
        id: UUID = UUID(),
        weightKg: Double = 0,
        note: String = "",
        recordedAt: Date = .now
    ) {
        self.id = id
        self.weightKg = weightKg
        self.note = note
        self.recordedAt = recordedAt
    }

    func weightInLbs() -> Double {
        weightKg * 2.20462
    }
}
