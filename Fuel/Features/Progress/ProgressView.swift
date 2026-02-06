import SwiftUI
import SwiftData

struct ProgressTabView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ProgressViewModel()
    @State private var showWeightLog = false

    var body: some View {
        ScrollView {
            VStack(spacing: FuelTheme.Spacing.xl) {
                // Weight summary
                if viewModel.currentWeight > 0 {
                    weightSummary
                        .fadeIn()
                }

                // Chart
                WeightChartView(
                    entries: viewModel.weightEntries,
                    goalWeight: viewModel.goalWeight
                )
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .fadeIn(delay: 0.1)

                // Goal progress
                if viewModel.goalWeight > 0 {
                    GoalProgressCard(
                        currentWeight: viewModel.currentWeight,
                        goalWeight: viewModel.goalWeight,
                        progress: viewModel.goalProgress
                    )
                    .padding(.horizontal, FuelTheme.Spacing.xl)
                    .fadeIn(delay: 0.2)
                }

                // History
                WeightHistoryList(
                    entries: viewModel.weightEntries,
                    onDelete: { entry in
                        viewModel.deleteWeight(entry)
                    }
                )
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .fadeIn(delay: 0.3)
            }
            .padding(.top, FuelTheme.Spacing.md)
            .padding(.bottom, FuelTheme.TabBar.height + FuelTheme.Spacing.xl)
        }
        .background(Color.fuelBackground)
        .navigationTitle("Progress")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showWeightLog = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .foregroundStyle(Color.fuelGreen)
                }
            }
        }
        .sheet(isPresented: $showWeightLog) {
            WeightLogSheet { weight, note in
                viewModel.addWeight(weight, note: note)
            }
            .presentationDetents([.medium])
        }
        .onAppear {
            viewModel.setup(modelContext: modelContext)
        }
        .refreshable {
            viewModel.refresh()
        }
    }

    private var weightSummary: some View {
        HStack(spacing: FuelTheme.Spacing.xl) {
            VStack(spacing: FuelTheme.Spacing.xxs) {
                Text("\(viewModel.currentWeight, specifier: "%.1f")")
                    .font(FuelTheme.Typography.statNumber)
                    .foregroundStyle(Color.fuelPrimaryText)

                Text("Current (kg)")
                    .font(FuelTheme.Typography.caption2)
                    .foregroundStyle(Color.fuelSecondaryText)
            }

            if viewModel.weightChange != 0 {
                VStack(spacing: FuelTheme.Spacing.xxs) {
                    HStack(spacing: 2) {
                        Image(systemName: viewModel.weightChange < 0 ? "arrow.down" : "arrow.up")
                            .font(.system(size: 12, weight: .bold))
                        Text("\(abs(viewModel.weightChange), specifier: "%.1f")")
                            .font(FuelTheme.Typography.statNumber)
                    }
                    .foregroundStyle(viewModel.weightChange < 0 ? Color.fuelSuccess : Color.fuelWarning)

                    Text("Change (kg)")
                        .font(FuelTheme.Typography.caption2)
                        .foregroundStyle(Color.fuelSecondaryText)
                }
            }

            if viewModel.goalWeight > 0 {
                VStack(spacing: FuelTheme.Spacing.xxs) {
                    Text("\(viewModel.goalWeight, specifier: "%.1f")")
                        .font(FuelTheme.Typography.statNumber)
                        .foregroundStyle(Color.fuelGreen)

                    Text("Goal (kg)")
                        .font(FuelTheme.Typography.caption2)
                        .foregroundStyle(Color.fuelSecondaryText)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(FuelTheme.Spacing.lg)
        .background(Color.fuelCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
        .padding(.horizontal, FuelTheme.Spacing.xl)
    }
}

#Preview {
    NavigationStack {
        ProgressTabView()
    }
    .modelContainer(for: [WeightEntry.self, UserProfile.self])
}
