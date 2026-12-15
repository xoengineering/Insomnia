import InsomniaCore
import SwiftUI

@main
struct InsomniaApp: App {
    @State private var caffeinator = Caffeinator()
    @State private var clock = MinuteClock()

    var body: some Scene {
        MenuBarExtra {
            InsomniaMenu(caffeinator: caffeinator, now: clock.now)
                // Apps targeting macOS 26+ hide menu item icons by default.
                .labelStyle(.titleAndIcon)
        } label: {
            Image(caffeinator.isRunning ? "SunriseOn" : "SunriseOff")
        }
    }
}
