import SwiftUI

struct PersonalDetailsView: View {
    @Environment(OnboardingViewModel.self) private var viewModel

    var body: some View {
        @Bindable var viewModel = viewModel

        ScrollView {
            VStack(spacing: FuelTheme.Spacing.xl) {
                Spacer()
                    .frame(height: FuelTheme.Spacing.lg)

                // Header
                VStack(spacing: FuelTheme.Spacing.sm) {
                    Text("About You")
                        .font(FuelTheme.Typography.largeTitle)
                        .foregroundStyle(Color.fuelPrimaryText)

                    Text("This helps us calculate your ideal targets")
                        .font(FuelTheme.Typography.body)
                        .foregroundStyle(Color.fuelSecondaryText)
                }
                .fadeIn(delay: 0.1)

                // Biological Sex
                VStack(alignment: .leading, spacing: FuelTheme.Spacing.sm) {
                    Text("Biological Sex")
                        .font(FuelTheme.Typography.headline)
                        .foregroundStyle(Color.fuelPrimaryText)

                    Picker("Biological Sex", selection: $viewModel.data.biologicalSex) {
                        Text("Male").tag(BiologicalSex.male)
                        Text("Female").tag(BiologicalSex.female)
                        Text("Other").tag(BiologicalSex.other)
                    }
                    .pickerStyle(.segmented)
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .fadeIn(delay: 0.2)

                // Birth Date
                VStack(alignment: .leading, spacing: FuelTheme.Spacing.sm) {
                    Text("Date of Birth")
                        .font(FuelTheme.Typography.headline)
                        .foregroundStyle(Color.fuelPrimaryText)

                    DatePicker(
                        "Date of Birth",
                        selection: $viewModel.data.birthDate,
                        in: ...Date.now,
                        displayedComponents: .date
                    )
                    .datePickerStyle(.compact)
                    .labelsHidden()
                    .padding(FuelTheme.Spacing.md)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.fuelCardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .fadeIn(delay: 0.3)

                // Height
                VStack(alignment: .leading, spacing: FuelTheme.Spacing.sm) {
                    HStack {
                        Text("Height")
                            .font(FuelTheme.Typography.headline)
                            .foregroundStyle(Color.fuelPrimaryText)

                        Spacer()

                        Picker("Units", selection: $viewModel.data.unitSystem) {
                            Text("Metric").tag(UnitSystem.metric)
                            Text("Imperial").tag(UnitSystem.imperial)
                        }
                        .pickerStyle(.segmented)
                        .frame(width: 160)
                    }

                    if viewModel.data.unitSystem == .metric {
                        HStack(spacing: FuelTheme.Spacing.sm) {
                            TextField("170", value: $viewModel.data.heightCm, format: .number)
                                .keyboardType(.decimalPad)
                                .font(FuelTheme.Typography.title2)
                                .foregroundStyle(Color.fuelPrimaryText)
                                .multilineTextAlignment(.center)
                                .padding(FuelTheme.Spacing.md)
                                .background(Color.fuelCardBackground)
                                .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))

                            Text("cm")
                                .font(FuelTheme.Typography.body)
                                .foregroundStyle(Color.fuelSecondaryText)
                        }
                    } else {
                        HStack(spacing: FuelTheme.Spacing.sm) {
                            let feet = Int(viewModel.data.heightCm / 2.54) / 12
                            let inches = Int(viewModel.data.heightCm / 2.54) % 12

                            TextField("5", value: Binding(
                                get: { feet },
                                set: { newFeet in
                                    viewModel.data.heightCm = Double(newFeet * 12 + inches) * 2.54
                                }
                            ), format: .number)
                            .keyboardType(.numberPad)
                            .font(FuelTheme.Typography.title2)
                            .foregroundStyle(Color.fuelPrimaryText)
                            .multilineTextAlignment(.center)
                            .padding(FuelTheme.Spacing.md)
                            .background(Color.fuelCardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))

                            Text("ft")
                                .font(FuelTheme.Typography.body)
                                .foregroundStyle(Color.fuelSecondaryText)

                            TextField("7", value: Binding(
                                get: { inches },
                                set: { newInches in
                                    viewModel.data.heightCm = Double(feet * 12 + newInches) * 2.54
                                }
                            ), format: .number)
                            .keyboardType(.numberPad)
                            .font(FuelTheme.Typography.title2)
                            .foregroundStyle(Color.fuelPrimaryText)
                            .multilineTextAlignment(.center)
                            .padding(FuelTheme.Spacing.md)
                            .background(Color.fuelCardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))

                            Text("in")
                                .font(FuelTheme.Typography.body)
                                .foregroundStyle(Color.fuelSecondaryText)
                        }
                    }
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .fadeIn(delay: 0.4)

                // Weight
                VStack(alignment: .leading, spacing: FuelTheme.Spacing.sm) {
                    Text("Current Weight")
                        .font(FuelTheme.Typography.headline)
                        .foregroundStyle(Color.fuelPrimaryText)

                    if viewModel.data.unitSystem == .metric {
                        HStack(spacing: FuelTheme.Spacing.sm) {
                            TextField("70", value: $viewModel.data.currentWeightKg, format: .number)
                                .keyboardType(.decimalPad)
                                .font(FuelTheme.Typography.title2)
                                .foregroundStyle(Color.fuelPrimaryText)
                                .multilineTextAlignment(.center)
                                .padding(FuelTheme.Spacing.md)
                                .background(Color.fuelCardBackground)
                                .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))

                            Text("kg")
                                .font(FuelTheme.Typography.body)
                                .foregroundStyle(Color.fuelSecondaryText)
                        }
                    } else {
                        HStack(spacing: FuelTheme.Spacing.sm) {
                            TextField("154", value: Binding(
                                get: { viewModel.data.currentWeightKg * 2.20462 },
                                set: { newLbs in
                                    viewModel.data.currentWeightKg = newLbs / 2.20462
                                }
                            ), format: .number)
                            .keyboardType(.decimalPad)
                            .font(FuelTheme.Typography.title2)
                            .foregroundStyle(Color.fuelPrimaryText)
                            .multilineTextAlignment(.center)
                            .padding(FuelTheme.Spacing.md)
                            .background(Color.fuelCardBackground)
                            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))

                            Text("lbs")
                                .font(FuelTheme.Typography.body)
                                .foregroundStyle(Color.fuelSecondaryText)
                        }
                    }
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .fadeIn(delay: 0.5)

                // CTA
                PrimaryButton(title: "Continue", isEnabled: viewModel.canProceed) {
                    viewModel.nextStep()
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .fadeIn(delay: 0.6)

                Spacer()
                    .frame(height: FuelTheme.Spacing.xxl)
            }
        }
        .scrollDismissesKeyboard(.interactively)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.fuelBackground)
    }

}

#Preview {
    PersonalDetailsView()
        .environment(OnboardingViewModel())
}
