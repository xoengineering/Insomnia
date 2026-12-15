import InsomniaCore
import SwiftUI

struct InsomniaMenu: View {
    let caffeinator: Caffeinator
    let now: Date

    @AppStorage("keepDisplayOn") private var keepDisplayOn = false

    private let supportURL = URL(string: "https://github.com/xoengineering/Insomnia")!
    private let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "?"

    private let durations: [Duration] = [
        .seconds(15 * 60),
        .seconds(30 * 60),
        .seconds(60 * 60),
        .seconds(2 * 60 * 60),
        .seconds(4 * 60 * 60),
        .seconds(8 * 60 * 60),
    ]

    var body: some View {
        Text(status)

        Divider()

        if caffeinator.isRunning {
            Button("Stop", systemImage: "pause") { caffeinator.stop() }
        } else {
            Button("Start", systemImage: "play") { caffeinator.start(keepDisplayOn: keepDisplayOn) }
        }

        Menu("Run For", systemImage: isRunningFor ? "alarm.fill" : "alarm") {
            ForEach(durations, id: \.self) { duration in
                Toggle(label(for: duration), isOn: isSelected(.duration(duration)))
            }
        }

        Menu("Run Until", systemImage: isRunningUntil ? "gauge.with.needle.fill" : "timer") {
            ForEach(UpcomingHours(now: now).dates(count: 12), id: \.self) { date in
                Toggle(date.formatted(date: .omitted, time: .shortened), isOn: isSelected(.until(date)))
            }
        }

        Divider()

        Toggle("Keep Display On", systemImage: keepDisplayOn ? "play.display" : "display", isOn: $keepDisplayOn)
            .onChange(of: keepDisplayOn) { caffeinator.changeDisplay(keepDisplayOn: keepDisplayOn) }

        Divider()

        Text("Version \(version)")
        Link("Support", destination: supportURL)

        Divider()

        Button("Quit Insomnia") { NSApplication.shared.terminate(nil) }
            .keyboardShortcut("q")
    }

    private var status: String {
        guard caffeinator.isRunning else { return "Sleeping normally" }
        guard let endDate = caffeinator.endDate else { return "Awake indefinitely" }
        return "Awake until \(endDate.formatted(date: .omitted, time: .shortened))"
    }

    private var isRunningFor: Bool {
        guard case .duration = caffeinator.mode else { return false }
        return true
    }

    private var isRunningUntil: Bool {
        guard case .until = caffeinator.mode else { return false }
        return true
    }

    private func label(for duration: Duration) -> String {
        duration.formatted(.units(allowed: [.hours, .minutes], width: .wide))
    }

    /// Checked while `mode` is running. Choosing it (again) starts a fresh session in that mode.
    private func isSelected(_ mode: WakeMode) -> Binding<Bool> {
        Binding(
            get: { caffeinator.mode == mode },
            set: { _ in caffeinator.start(keepDisplayOn: keepDisplayOn, mode: mode) }
        )
    }
}
