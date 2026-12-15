import Foundation
import Observation

/// Runs and tracks a single `caffeinate` process.
@MainActor
@Observable
public final class Caffeinator {
    public private(set) var endDate: Date?
    public private(set) var keepsDisplayOn = false
    public private(set) var mode: WakeMode?

    private var process: Process?

    public init() {}

    public var isRunning: Bool { process != nil }

    public var processIdentifier: Int32? { process?.processIdentifier }

    public func start(keepDisplayOn: Bool, mode: WakeMode = .indefinitely) {
        let endDate = mode.endDate(from: .now)
        launch(keepDisplayOn: keepDisplayOn, mode: mode, endDate: endDate)
    }

    /// Restarts the running session with a new display setting, keeping its mode and end date.
    public func changeDisplay(keepDisplayOn: Bool) {
        guard let mode else { return }
        launch(keepDisplayOn: keepDisplayOn, mode: mode, endDate: endDate)
    }

    public func stop() {
        guard let process else { return }
        self.process = nil
        endDate = nil
        mode = nil
        process.terminate()
    }

    private func launch(keepDisplayOn: Bool, mode: WakeMode, endDate: Date?) {
        stop()

        let duration = endDate.map { max(1, $0.timeIntervalSinceNow) }
        let command = CaffeinateCommand(
            keepDisplayOn: keepDisplayOn,
            duration: duration,
            watchedProcessID: ProcessInfo.processInfo.processIdentifier
        )

        let process = Process()
        process.executableURL = command.executable
        process.arguments = command.arguments
        process.terminationHandler = { [weak self] finished in
            Task { @MainActor in self?.processDidFinish(finished) }
        }

        do {
            try process.run()
        } catch {
            return
        }

        self.endDate = endDate
        self.keepsDisplayOn = keepDisplayOn
        self.mode = mode
        self.process = process
    }

    private func processDidFinish(_ finished: Process) {
        guard finished === process else { return }
        process = nil
        endDate = nil
        mode = nil
    }
}
