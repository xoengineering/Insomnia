import Foundation

/// How long a session keeps the Mac awake.
public enum WakeMode: Hashable, Sendable {
    case duration(Duration)
    case indefinitely
    case until(Date)

    public func endDate(from start: Date) -> Date? {
        switch self {
        case .indefinitely: return nil
        case .until(let date): return date
        case .duration(let length): return start.addingTimeInterval(TimeInterval(length.components.seconds))
        }
    }
}
