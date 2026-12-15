import Foundation
import Observation

/// Publishes the current time once a minute so the menu's times stay fresh.
@MainActor
@Observable
final class MinuteClock {
    private(set) var now = Date.now

    init() {
        Task { [weak self] in
            while let self {
                let secondsUntilNextMinute = 60 - Date.now.timeIntervalSince1970.truncatingRemainder(dividingBy: 60)
                try? await Task.sleep(for: .seconds(secondsUntilNextMinute))
                self.now = .now
            }
        }
    }
}
