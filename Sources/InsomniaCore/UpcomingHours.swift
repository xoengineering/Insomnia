import Foundation

/// The next whole hours after a moment, for the "Run Until" menu.
public struct UpcomingHours: Sendable {
    public let calendar: Calendar
    public let now: Date

    public init(now: Date = .now, calendar: Calendar = .current) {
        self.calendar = calendar
        self.now = now
    }

    public func dates(count: Int) -> [Date] {
        let topOfHour = DateComponents(minute: 0, second: 0)
        var dates: [Date] = []
        var cursor = now
        while dates.count < count {
            guard
                let next = calendar.nextDate(after: cursor, matching: topOfHour, matchingPolicy: .nextTime)
            else { break }
            dates.append(next)
            cursor = next
        }
        return dates
    }
}
