import SwiftUI

@main
struct InsomniaApp: App {
    var body: some Scene {
        MenuBarExtra("Insomnia", systemImage: "sunrise") {
            Button("Quit Insomnia") { NSApplication.shared.terminate(nil) }
        }
    }
}
