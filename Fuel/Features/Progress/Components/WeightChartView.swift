import SwiftUI
import Charts

struct WeightChartView: View {
    let entries: [WeightEntry]
    let goalWeight: Double

    var body: some View {
        VStack(alignment: .leading, spacing: FuelTheme.Spacing.sm) {
            Text("Weight Trend")
                .font(FuelTheme.Typography.headline)
                .foregroundStyle(Color.fuelPrimaryText)

            if entries.isEmpty {
                emptyChart
            } else {
                chart
            }
        }
        .padding(FuelTheme.Spacing.lg)
        .background(Color.fuelCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
    }

    private var chart: some View {
        Chart {
            ForEach(entries.reversed(), id: \.id) { entry in
                LineMark(
                    x: .value("Date", entry.recordedAt),
                    y: .value("Weight", entry.weightKg)
                )
                .foregroundStyle(Color.fuelGreen)
                .lineStyle(StrokeStyle(lineWidth: 2.5))

                AreaMark(
                    x: .value("Date", entry.recordedAt),
                    y: .value("Weight", entry.weightKg)
                )
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color.fuelGreen.opacity(0.2), Color.fuelGreen.opacity(0.0)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )

                PointMark(
                    x: .value("Date", entry.recordedAt),
                    y: .value("Weight", entry.weightKg)
                )
                .foregroundStyle(Color.fuelGreen)
                .symbolSize(30)
            }

            if goalWeight > 0 {
                RuleMark(y: .value("Goal", goalWeight))
                    .foregroundStyle(Color.fuelGreen.opacity(0.5))
                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [5, 5]))
                    .annotation(position: .top, alignment: .trailing) {
                        Text("Goal")
                            .font(FuelTheme.Typography.caption2)
                            .foregroundStyle(Color.fuelGreen)
                    }
            }
        }
        .chartYAxis {
            AxisMarks(position: .leading) { _ in
                AxisValueLabel()
                    .font(FuelTheme.Typography.caption2)
                AxisGridLine()
                    .foregroundStyle(Color.fuelSeparator)
            }
        }
        .chartXAxis {
            AxisMarks { _ in
                AxisValueLabel(format: .dateTime.month(.abbreviated).day())
                    .font(FuelTheme.Typography.caption2)
            }
        }
        .frame(height: 200)
    }

    private var emptyChart: some View {
        VStack(spacing: FuelTheme.Spacing.md) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.system(size: 32))
                .foregroundStyle(Color.fuelTertiaryText)

            Text("Log your weight to see trends")
                .font(FuelTheme.Typography.caption1)
                .foregroundStyle(Color.fuelSecondaryText)
        }
        .frame(height: 200)
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    WeightChartView(entries: [], goalWeight: 70)
        .padding()
}
