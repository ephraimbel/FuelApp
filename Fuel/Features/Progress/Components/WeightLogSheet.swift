import SwiftUI

struct WeightLogSheet: View {
    @Environment(\.dismiss) private var dismiss
    var onSave: ((Double, String) -> Void)?

    @State private var weightString = ""
    @State private var note = ""
    @State private var useMetric = true

    var weightValue: Double? {
        guard let val = Double(weightString), val > 0 else { return nil }
        return useMetric ? val : val / 2.20462
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: FuelTheme.Spacing.xxl) {
                Spacer()

                // Unit toggle
                Picker("Unit", selection: $useMetric) {
                    Text("kg").tag(true)
                    Text("lbs").tag(false)
                }
                .pickerStyle(.segmented)
                .frame(width: 160)

                // Weight input
                HStack(alignment: .firstTextBaseline, spacing: FuelTheme.Spacing.xs) {
                    TextField("0", text: $weightString)
                        .font(.system(size: 56, weight: .bold, design: .rounded))
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.center)
                        .frame(width: 180)

                    Text(useMetric ? "kg" : "lbs")
                        .font(FuelTheme.Typography.title2)
                        .foregroundStyle(Color.fuelSecondaryText)
                }

                // Note
                TextField("Note (optional)", text: $note)
                    .font(FuelTheme.Typography.body)
                    .padding(FuelTheme.Spacing.md)
                    .background(Color.fuelCardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))
                    .padding(.horizontal, FuelTheme.Spacing.xl)

                Spacer()

                PrimaryButton(title: "Log Weight", isEnabled: weightValue != nil) {
                    if let weight = weightValue {
                        onSave?(weight, note)
                        dismiss()
                    }
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .padding(.bottom, FuelTheme.Spacing.xl)
            }
            .background(Color.fuelBackground)
            .navigationTitle("Log Weight")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    WeightLogSheet()
}
