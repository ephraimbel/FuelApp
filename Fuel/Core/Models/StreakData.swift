import Foundation
import SwiftData

@Model
final class StreakData {
    var id: UUID
    var currentStreak: Int
    var longestStreak: Int
    var lastLogDate: Date?
    var streakStartDate: Date?

    init(
        id: UUID = UUID(),
        currentStreak: Int = 0,
        longestStreak: Int = 0,
        lastLogDate: Date? = nil,
        streakStartDate: Date? = nil
    ) {
        self.id = id
        self.currentStreak = currentStreak
        self.longestStreak = longestStreak
        self.lastLogDate = lastLogDate
        self.streakStartDate = streakStartDate
    }

    func updateStreak(for date: Date = .now) {
        let calendar = Calendar.current

        guard let lastLog = lastLogDate else {
            currentStreak = 1
            lastLogDate = date
            streakStartDate = date
            longestStreak = max(longestStreak, 1)
            return
        }

        if calendar.isDate(date, inSameDayAs: lastLog) {
            return
        }

        let daysSinceLast = calendar.dateComponents([.day], from: lastLog, to: date).day ?? 0

        if daysSinceLast == 1 {
            currentStreak += 1
            lastLogDate = date
            longestStreak = max(longestStreak, currentStreak)
        } else if daysSinceLast > 1 {
            currentStreak = 1
            lastLogDate = date
            streakStartDate = date
        }
    }
}
