import SwiftUI

struct CounterCardView: View {
    let count: Int
    let icon: Image
    let subtitle: String
    let onIncrement: () -> Void
    let onDecrement: () -> Void
    let canDecrement: Bool
    let isActive: Bool

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Button(action: onDecrement) {
                    Image(systemName: "minus.circle")
                }
                .disabled(!canDecrement)

                Text("\(count)")
                    .font(.title2)
                    .fontWeight(.semibold)

                Button(action: onIncrement) {
                    Image(systemName: "plus.circle")
                }
            }
            icon
                .font(.largeTitle)
                .opacity(isActive ? 1 : 0.3)

            Text(subtitle)
                .font(.headline)
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 12)
                        .fill(Color(UIColor.secondarySystemBackground)))
    }
}
