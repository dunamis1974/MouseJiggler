import SwiftUI

@main
struct MouseJigglerApp: App {
    @StateObject private var jiggler = Jiggler()

    var body: some Scene {
        MenuBarExtra {
            SettingsView(jiggler: jiggler)
        } label: {
            Image(systemName: jiggler.enabled ? "magicmouse.fill" : "magicmouse")
        }
        .menuBarExtraStyle(.window)
    }
}
