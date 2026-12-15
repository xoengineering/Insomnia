import Foundation
import Testing

@testable import InsomniaCore

@Suite struct UpcomingHoursTests {
    let calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!
        return calendar
    }()

    func date(_ hour: Int, _ minute: Int, day: Int = 14) -> Date {
        let components = DateComponents(year: 2026, month: 12, day: day, hour: hour, minute: minute)
        return calendar.date(from: components)!
    }

    @Test func startsAtNextWholeHour() {
        let hours = UpcomingHours(now: date(9, 20), calendar: calendar).dates(count: 3)

        #expect(hours == [date(10, 0), date(11, 0), date(12, 0)])
    }

    @Test func skipsCurrentHourWhenExactlyOnIt() {
        let hours = UpcomingHours(now: date(9, 0), calendar: calendar).dates(count: 1)

        #expect(hours == [date(10, 0)])
    }

    @Test func rollsOverMidnight() {
        let hours = UpcomingHours(now: date(23, 5), calendar: calendar).dates(count: 2)

        #expect(hours == [date(0, 0, day: 15), date(1, 0, day: 15)])
    }
}
