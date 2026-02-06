import SwiftUI

struct CaptureButton: View {
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .stroke(.white, lineWidth: 4)
                    .frame(width: 72, height: 72)

                Circle()
                    .fill(.white)
                    .frame(width: 60, height: 60)
                    .scaleEffect(isPressed ? 0.85 : 1.0)
            }
        }
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    withAnimation(FuelTheme.Animation.quick) { isPressed = true }
                }
                .onEnded { _ in
                    withAnimation(FuelTheme.Animation.quick) { isPressed = false }
                }
        )
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        CaptureButton {}
    }
}
