import SwiftUI

struct AnimatedBackgroundView: View {
    var body: some View {
        // Placeholder animated background
        LinearGradient(
            gradient: Gradient(colors: [.black, .gray]),
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}
