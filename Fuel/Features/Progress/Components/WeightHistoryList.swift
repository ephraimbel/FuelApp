import SwiftUI

struct WeightHistoryList: View {
    let entries: [WeightEntry]
    var onDelete: ((WeightEntry) -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: FuelTheme.Spacing.sm) {
            Text("History")
                .font(FuelTheme.Typography.headline)
                .foregroundStyle(Color.fuelPrimaryText)

            if entries.isEmpty {
                Text("No weight entries yet")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .padding(.vertical, FuelTheme.Spacing.lg)
            } else {
                ForEach(entries, id: \.id) { entry in
                    weightRow(entry)
                }
            }
        }
        .padding(FuelTheme.Spacing.lg)
        .background(Color.fuelCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
    }

    private func weightRow(_ entry: WeightEntry) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                Text("\(entry.weightKg, specifier: "%.1f") kg")
                    .font(FuelTheme.Typography.macroNumber)
                    .foregroundStyle(Color.fuelPrimaryText)

                Text(entry.recordedAt.formatted(date: .abbreviated, time: .shortened))
                    .font(FuelTheme.Typography.caption2)
                    .foregroundStyle(Color.fuelSecondaryText)
            }

            if !entry.note.isEmpty {
                Spacer()
                Text(entry.note)
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(Color.fuelTertiaryText)
                    .lineLimit(1)
            }

            Spacer()

            if let onDelete {
                Button {
                    onDelete(entry)
                } label: {
                    Image(systemName: "trash")
                        .font(.system(size: 14))
                        .foregroundStyle(Color.fuelError)
                }
            }
        }
        .padding(.vertical, FuelTheme.Spacing.xs)
    }
}
