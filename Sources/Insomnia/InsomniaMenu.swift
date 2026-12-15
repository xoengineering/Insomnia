import InsomniaCore
import SwiftUI

struct InsomniaMenu: View {
    let caffeinator: Caffeinator
    let now: Date

    @AppStorage("keepDisplayOn") private var keepDisplayOn = false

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
            Button("Stop") { caffeinator.stop() }
        } else {
            Button("Start") { caffeinator.start(keepDisplayOn: keepDisplayOn) }
        }

        Menu("Run For") {
            ForEach(durations, id: \.self) { duration in
                Button(label(for: duration)) { start(until: .now.addingTimeInterval(seconds(of: duration))) }
            }
        }

        Menu("Run Until") {
            ForEach(UpcomingHours(now: now).dates(count: 12), id: \.self) { date in
                Button(date.formatted(date: .omitted, time: .shortened)) { start(until: date) }
            }
        }

        Divider()

        Toggle("Keep Display On", isOn: $keepDisplayOn)
            .onChange(of: keepDisplayOn) { restartIfRunning() }

        Divider()

        Button("Quit Insomnia") { NSApplication.shared.terminate(nil) }
            .keyboardShortcut("q")
    }

    private var status: String {
        guard caffeinator.isRunning else { return "Sleeping normally" }
        guard let endDate = caffeinator.endDate else { return "Awake indefinitely" }
        return "Awake until \(endDate.formatted(date: .omitted, time: .shortened))"
    }

    private func label(for duration: Duration) -> String {
        duration.formatted(.units(allowed: [.hours, .minutes], width: .wide))
    }

    private func seconds(of duration: Duration) -> TimeInterval {
        TimeInterval(duration.components.seconds)
    }

    private func start(until endDate: Date) {
        caffeinator.start(keepDisplayOn: keepDisplayOn, until: endDate)
    }

    private func restartIfRunning() {
        guard caffeinator.isRunning else { return }
        caffeinator.start(keepDisplayOn: keepDisplayOn, until: caffeinator.endDate)
    }
}
