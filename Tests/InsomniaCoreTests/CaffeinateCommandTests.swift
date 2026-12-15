import Testing

@testable import InsomniaCore

@Suite struct CaffeinateCommandTests {
    @Test func executableIsCaffeinate() {
        let command = CaffeinateCommand(keepDisplayOn: false)

        #expect(command.executable.path == "/usr/bin/caffeinate")
    }

    @Test func preventsIdleSleepByDefault() {
        let command = CaffeinateCommand(keepDisplayOn: false)

        #expect(command.arguments == ["-i"])
    }

    @Test func keepsDisplayOn() {
        let command = CaffeinateCommand(keepDisplayOn: true)

        #expect(command.arguments == ["-d", "-i"])
    }

    @Test func runsForFixedDuration() {
        let command = CaffeinateCommand(keepDisplayOn: false, duration: 3600)

        #expect(command.arguments == ["-i", "-t", "3600"])
    }

    @Test func roundsDurationUpToWholeSeconds() {
        let command = CaffeinateCommand(keepDisplayOn: false, duration: 59.2)

        #expect(command.arguments == ["-i", "-t", "60"])
    }

    @Test func watchesOwningProcess() {
        let command = CaffeinateCommand(keepDisplayOn: false, watchedProcessID: 42)

        #expect(command.arguments == ["-i", "-w", "42"])
    }

    @Test func combinesAllOptions() {
        let command = CaffeinateCommand(keepDisplayOn: true, duration: 900, watchedProcessID: 7)

        #expect(command.arguments == ["-d", "-i", "-t", "900", "-w", "7"])
    }
}
