import Foundation

/// Builds the `caffeinate` invocation for a set of options.
public struct CaffeinateCommand: Equatable, Sendable {
    public let duration: TimeInterval?
    public let keepDisplayOn: Bool
    public let watchedProcessID: Int32?

    public init(keepDisplayOn: Bool, duration: TimeInterval? = nil, watchedProcessID: Int32? = nil) {
        self.duration = duration
        self.keepDisplayOn = keepDisplayOn
        self.watchedProcessID = watchedProcessID
    }

    public var executable: URL { URL(filePath: "/usr/bin/caffeinate") }

    public var arguments: [String] {
        var arguments: [String] = []
        if keepDisplayOn { arguments.append("-d") }
        arguments.append("-i")
        if let duration {
            let seconds = Int(duration.rounded(.up))
            arguments += ["-t", String(seconds)]
        }
        if let watchedProcessID { arguments += ["-w", String(watchedProcessID)] }
        return arguments
    }
}
