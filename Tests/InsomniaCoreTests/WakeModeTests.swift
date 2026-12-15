import Foundation
import Testing

@testable import InsomniaCore

@Suite struct WakeModeTests {
    let start = Date(timeIntervalSinceReferenceDate: 800_000_000)

    @Test func indefinitelyHasNoEndDate() {
        #expect(WakeMode.indefinitely.endDate(from: start) == nil)
    }

    @Test func durationEndsThatLongAfterStart() {
        let mode = WakeMode.duration(.seconds(15 * 60))

        #expect(mode.endDate(from: start) == start.addingTimeInterval(900))
    }

    @Test func untilEndsAtItsDate() {
        let target = start.addingTimeInterval(3600)

        #expect(WakeMode.until(target).endDate(from: start) == target)
    }
}
