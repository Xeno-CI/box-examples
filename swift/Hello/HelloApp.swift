import SwiftUI

@main
struct HelloApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 16) {
            Text("Hello from a Mac in the cloud")
                .font(.title2)
            Text(Greeting.text(taps: count))
                .accessibilityIdentifier("count")
            Button("Tap") { count += 1 }
                .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

enum Greeting {
    static func text(taps: Int) -> String {
        taps == 0 ? "No taps yet" : "Tapped \(taps) time\(taps == 1 ? "" : "s")"
    }
}
