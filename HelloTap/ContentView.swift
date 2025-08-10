import SwiftUI

struct ContentView: View {
    @State private var colorIndex = 0
    private let colors: [Color] = [.black, .orange, .green]

    var body: some View {
        ZStack {
            // Always-white background
            Color.white
                .ignoresSafeArea()

            // The text whose color changes
            Text("Hello World")
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .foregroundColor(colors[colorIndex])
                .accessibilityLabel("Hello World")
        }
        // Tap anywhere to cycle the color
        .onTapGesture {
            colorIndex = (colorIndex + 1) % colors.count
        }
    }
}

#Preview {
    ContentView()
}
