import SwiftUI

@main
struct MuyuWidgetApp: App {
    var body: Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("电子木鱼")
                .font(.title)
                .bold()
            Text("功德 1000")
                .font(.headline)
        }
    }
}
