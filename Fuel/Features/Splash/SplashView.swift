import SwiftUI

struct SplashView: View {
    let onComplete: () -> Void

    @State private var showLogo = false
    @State private var showTagline = false
    @State private var pulseScale = 1.0

    var body: some View {
        ZStack {
            Color.fuelBackground
                .ignoresSafeArea()

            VStack(spacing: FuelTheme.Spacing.lg) {
                // Logo
                ZStack {
                    Circle()
                        .fill(Color.fuelGreen.opacity(0.1))
                        .frame(width: 120, height: 120)
                        .scaleEffect(pulseScale)

                    Image(systemName: "flame.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(Color.fuelGreen)
                }
                .scaleEffect(showLogo ? 1 : 0.3)
                .opacity(showLogo ? 1 : 0)

                Text("Fuel")
                    .font(.system(size: 42, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.fuelGreen)
                    .scaleEffect(showLogo ? 1 : 0.8)
                    .opacity(showLogo ? 1 : 0)

                Text("Smart calorie tracking")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .opacity(showTagline ? 1 : 0)
                    .offset(y: showTagline ? 0 : 10)
            }
        }
        .onAppear {
            withAnimation(FuelTheme.Animation.bouncy) {
                showLogo = true
            }
            withAnimation(FuelTheme.Animation.smooth.delay(0.3)) {
                showTagline = true
            }
            withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true).delay(0.5)) {
                pulseScale = 1.15
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                onComplete()
            }
        }
    }
}

#Preview {
    SplashView {}
}
