import SwiftUI

struct SettingsView: View {
    @ObservedObject var jiggler: Jiggler

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Toggle("Enabled", isOn: $jiggler.enabled)
                .toggleStyle(.switch)

            if !jiggler.isTrusted {
                VStack(alignment: .leading, spacing: 6) {
                    Label("Accessibility permission required", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                    Button("Open System Settings") {
                        let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")!
                        NSWorkspace.shared.open(url)
                    }
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Every \(Int(jiggler.interval)) seconds")
                Slider(value: $jiggler.interval, in: 5...600, step: 5)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Distance: \(Int(jiggler.distance)) px")
                Slider(value: $jiggler.distance, in: 1...500, step: 1)
            }

            Divider()

            Button("Quit MouseJiggler") {
                NSApplication.shared.terminate(nil)
            }
        }
        .padding(14)
        .frame(width: 260)
    }
}
