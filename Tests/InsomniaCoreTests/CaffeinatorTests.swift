import Foundation
import Testing

@testable import InsomniaCore

@MainActor
@Suite(.serialized) struct CaffeinatorTests {
    @Test func startsIndefinitelyAndStops() {
        let caffeinator = Caffeinator()

        caffeinator.start(keepDisplayOn: false)

        #expect(caffeinator.isRunning)
        #expect(caffeinator.endDate == nil)

        caffeinator.stop()

        #expect(!caffeinator.isRunning)
    }

    @Test func remembersDisplayOption() {
        let caffeinator = Caffeinator()

        caffeinator.start(keepDisplayOn: true)
        defer { caffeinator.stop() }

        #expect(caffeinator.keepsDisplayOn)
    }

    @Test func stopsOnItsOwnAtEndDate() async throws {
        let caffeinator = Caffeinator()
        let endDate = Date.now.addingTimeInterval(1)

        caffeinator.start(keepDisplayOn: false, mode: .until(endDate))

        #expect(caffeinator.isRunning)
        #expect(caffeinator.endDate == endDate)

        for _ in 0..<50 where caffeinator.isRunning {
            try await Task.sleep(for: .milliseconds(100))
        }

        #expect(!caffeinator.isRunning)
        #expect(caffeinator.endDate == nil)
    }

    @Test func remembersModeUntilStopped() {
        let caffeinator = Caffeinator()
        let mode = WakeMode.duration(.seconds(15 * 60))

        caffeinator.start(keepDisplayOn: false, mode: mode)

        #expect(caffeinator.mode == mode)

        caffeinator.stop()

        #expect(caffeinator.mode == nil)
    }

    @Test func forgetsModeWhenFinishedOnItsOwn() async throws {
        let caffeinator = Caffeinator()

        caffeinator.start(keepDisplayOn: false, mode: .duration(.seconds(1)))

        for _ in 0..<50 where caffeinator.isRunning {
            try await Task.sleep(for: .milliseconds(100))
        }

        #expect(caffeinator.mode == nil)
    }

    @Test func changingDisplayKeepsModeAndEndDate() {
        let caffeinator = Caffeinator()
        let mode = WakeMode.duration(.seconds(15 * 60))

        caffeinator.start(keepDisplayOn: false, mode: mode)
        defer { caffeinator.stop() }
        let endDate = caffeinator.endDate
        let firstProcessID = caffeinator.processIdentifier

        caffeinator.changeDisplay(keepDisplayOn: true)

        #expect(caffeinator.processIdentifier != firstProcessID)
        #expect(caffeinator.keepsDisplayOn)
        #expect(caffeinator.mode == mode)
        #expect(caffeinator.endDate == endDate)
    }

    @Test func changingDisplayWhileStoppedDoesNothing() {
        let caffeinator = Caffeinator()

        caffeinator.changeDisplay(keepDisplayOn: true)

        #expect(!caffeinator.isRunning)
    }

    @Test func restartingReplacesPreviousSession() {
        let caffeinator = Caffeinator()

        caffeinator.start(keepDisplayOn: false)
        let firstProcessID = caffeinator.processIdentifier
        caffeinator.start(keepDisplayOn: true)
        defer { caffeinator.stop() }

        #expect(caffeinator.processIdentifier != firstProcessID)
        #expect(caffeinator.isRunning)
    }
}
