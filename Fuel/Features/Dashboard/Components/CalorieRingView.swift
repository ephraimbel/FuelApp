import SwiftUI

struct CalorieRingView: View {
    let consumed: Int
    let target: Int
    var lineWidth: CGFloat = 20
    var size: CGFloat = 200

    @State private var animatedProgress: Double = 0

    private var progress: Double {
        guard target > 0 else { return 0 }
        return min(Double(consumed) / Double(target), 1.0)
    }

    private var remaining: Int {
        max(target - consumed, 0)
    }

    private var ringColor: Color {
        if progress >= 1.0 { return .fuelWarning }
        if progress >= 0.8 { return .fuelGreen }
        return .fuelGreen
    }

    var body: some View {
        ZStack {
            // Background ring
            Circle()
                .stroke(Color.fuelGreen.opacity(0.12), lineWidth: lineWidth)

            // Progress ring
            Circle()
                .trim(from: 0, to: animatedProgress)
                .stroke(
                    AngularGradient(
                        colors: [.fuelGreen, .fuelGreenLight, .fuelGreen],
                        center: .center,
                        startAngle: .degrees(-90),
                        endAngle: .degrees(270)
                    ),
                    style: StrokeStyle(lineWidth: lineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))

            // Center content
            VStack(spacing: FuelTheme.Spacing.xxs) {
                Text("\(remaining)")
                    .font(FuelTheme.Typography.ringNumber)
                    .foregroundStyle(Color.fuelPrimaryText)
                    .contentTransition(.numericText())

                Text("remaining")
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(Color.fuelSecondaryText)

                Text("\(consumed) / \(target) kcal")
                    .font(FuelTheme.Typography.caption2)
                    .foregroundStyle(Color.fuelTertiaryText)
            }
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(FuelTheme.Animation.smooth.delay(0.3)) {
                animatedProgress = progress
            }
        }
        .onChange(of: consumed) {
            withAnimation(FuelTheme.Animation.smooth) {
                animatedProgress = progress
            }
        }
    }
}

#Preview {
    VStack(spacing: 32) {
        CalorieRingView(consumed: 1200, target: 2000)
        CalorieRingView(consumed: 1800, target: 2000)
        CalorieRingView(consumed: 2200, target: 2000)
    }
}
