import InsomniaCore
import SwiftUI

@main
struct InsomniaApp: App {
    @State private var caffeinator = Caffeinator()
    @State private var clock = MinuteClock()

    var body: some Scene {
        MenuBarExtra {
            InsomniaMenu(caffeinator: caffeinator, now: clock.now)
        } label: {
            Image(systemName: caffeinator.isRunning ? "sunrise.fill" : "sunrise")
        }
    }
}
