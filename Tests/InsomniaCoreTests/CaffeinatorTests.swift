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
