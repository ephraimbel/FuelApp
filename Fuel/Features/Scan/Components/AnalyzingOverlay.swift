import SwiftUI

struct AnalyzingOverlay: View {
    @State private var rotation = 0.0

    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()

            VStack(spacing: FuelTheme.Spacing.xl) {
                ZStack {
                    Circle()
                        .stroke(Color.fuelGreen.opacity(0.3), lineWidth: 3)
                        .frame(width: 64, height: 64)

                    Circle()
                        .trim(from: 0, to: 0.3)
                        .stroke(Color.fuelGreen, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                        .frame(width: 64, height: 64)
                        .rotationEffect(.degrees(rotation))

                    Image(systemName: "sparkles")
                        .font(.system(size: 24))
                        .foregroundStyle(Color.fuelGreen)
                }

                VStack(spacing: FuelTheme.Spacing.sm) {
                    Text("Analyzing your meal...")
                        .font(FuelTheme.Typography.headline)
                        .foregroundStyle(.white)

                    Text("AI is identifying nutrition info")
                        .font(FuelTheme.Typography.caption1)
                        .foregroundStyle(.white.opacity(0.7))
                }
            }
            .padding(FuelTheme.Spacing.xxl)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
        }
        .onAppear {
            withAnimation(.linear(duration: 1).repeatForever(autoreverses: false)) {
                rotation = 360
            }
        }
    }
}

#Preview {
    AnalyzingOverlay()
}
