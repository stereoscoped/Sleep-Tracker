import Foundation

struct SleepSession: Identifiable {
    let id: String
    let wakeDate: Date
    let durationHours: Double
    let bedtime: String
    let wakeTime: String
    let score: Int

    var formattedDuration: String {
        let hours = Int(durationHours)
        let minutes = Int((durationHours - Double(hours)) * 60)
        return "\(hours)h \(minutes)m"
    }
}

enum SampleSleepData {
    static let records: [SleepSession] = [
        session(daysAgo: 1, duration: 7.5, bedtime: "10:42 PM", wakeTime: "6:12 AM", score: 86),
        session(daysAgo: 2, duration: 7.0, bedtime: "11:05 PM", wakeTime: "6:05 AM", score: 81),
        session(daysAgo: 3, duration: 8.0, bedtime: "10:18 PM", wakeTime: "6:18 AM", score: 91),
        session(daysAgo: 4, duration: 6.5, bedtime: "11:40 PM", wakeTime: "6:10 AM", score: 74),
        session(daysAgo: 5, duration: 7.75, bedtime: "10:30 PM", wakeTime: "6:15 AM", score: 89),
        session(daysAgo: 6, duration: 7.25, bedtime: "10:55 PM", wakeTime: "6:10 AM", score: 84),
        session(daysAgo: 7, duration: 6.75, bedtime: "11:15 PM", wakeTime: "6:00 AM", score: 78)
    ]

    private static func session(
        daysAgo: Int,
        duration: Double,
        bedtime: String,
        wakeTime: String,
        score: Int
    ) -> SleepSession {
        SleepSession(
            id: "\(daysAgo)",
            wakeDate: Calendar.current.date(byAdding: .day, value: -daysAgo, to: .now) ?? .now,
            durationHours: duration,
            bedtime: bedtime,
            wakeTime: wakeTime,
            score: score
        )
    }
}
