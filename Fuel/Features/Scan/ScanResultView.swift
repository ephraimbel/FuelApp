import SwiftUI
import SwiftData

struct ScanResultView: View {
    let image: UIImage
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = ScanResultViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: FuelTheme.Spacing.xl) {
                    // Food image
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 240)
                        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
                        .padding(.horizontal, FuelTheme.Spacing.xl)

                    if viewModel.isAnalyzing {
                        AnalyzingOverlay()
                            .frame(height: 200)
                    } else if let error = viewModel.error {
                        errorView(error)
                    } else if viewModel.analysisResult != nil {
                        resultContent
                    }
                }
                .padding(.top, FuelTheme.Spacing.md)
            }
            .background(Color.fuelBackground)
            .navigationTitle("Scan Result")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
        .onAppear {
            viewModel.setup(modelContext: modelContext)
            Task {
                await viewModel.analyzeImage(image)
            }
        }
        .onChange(of: viewModel.isSaved) {
            if viewModel.isSaved {
                dismiss()
            }
        }
    }

    // MARK: - Result Content

    private var resultContent: some View {
        VStack(spacing: FuelTheme.Spacing.lg) {
            // Food name
            if let result = viewModel.analysisResult {
                VStack(spacing: FuelTheme.Spacing.xs) {
                    Text(result.name)
                        .font(FuelTheme.Typography.title2)
                        .foregroundStyle(Color.fuelPrimaryText)

                    Text(result.servingDescription)
                        .font(FuelTheme.Typography.caption1)
                        .foregroundStyle(Color.fuelSecondaryText)

                    // Confidence badge
                    HStack(spacing: FuelTheme.Spacing.xs) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 10))
                        Text("\(Int(result.confidence * 100))% confidence")
                            .font(FuelTheme.Typography.caption2)
                    }
                    .foregroundStyle(Color.fuelGreen)
                    .padding(.horizontal, FuelTheme.Spacing.sm)
                    .padding(.vertical, FuelTheme.Spacing.xxs)
                    .background(Color.fuelGreen.opacity(0.1))
                    .clipShape(Capsule())
                }
            }

            // Macros
            MacroRow(
                calories: viewModel.adjustedCalories,
                protein: viewModel.adjustedProtein,
                carbs: viewModel.adjustedCarbs,
                fat: viewModel.adjustedFat
            )
            .padding(FuelTheme.Spacing.lg)
            .background(Color.fuelCardBackground)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))
            .padding(.horizontal, FuelTheme.Spacing.xl)

            // Portion adjuster
            PortionAdjuster(
                multiplier: Binding(
                    get: { viewModel.portionMultiplier },
                    set: { viewModel.portionMultiplier = $0 }
                ),
                onIncrement: { viewModel.incrementPortion() },
                onDecrement: { viewModel.decrementPortion() }
            )
            .padding(.horizontal, FuelTheme.Spacing.xl)

            // Meal type picker
            VStack(alignment: .leading, spacing: FuelTheme.Spacing.sm) {
                Text("Meal Type")
                    .font(FuelTheme.Typography.headline)
                    .foregroundStyle(Color.fuelPrimaryText)

                MealTypePicker(selectedType: Binding(
                    get: { viewModel.selectedMealType },
                    set: { viewModel.selectedMealType = $0 }
                ))
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)

            // Save button
            PrimaryButton(title: "Log Meal", icon: "plus.circle.fill") {
                viewModel.saveMeal(imageData: image.jpegData(compressionQuality: 0.7))
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)
            .padding(.bottom, FuelTheme.Spacing.xxl)
        }
    }

    private func errorView(_ message: String) -> some View {
        VStack(spacing: FuelTheme.Spacing.lg) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 36))
                .foregroundStyle(Color.fuelWarning)

            Text(message)
                .font(FuelTheme.Typography.body)
                .foregroundStyle(Color.fuelSecondaryText)
                .multilineTextAlignment(.center)

            SecondaryButton(title: "Try Again") {
                Task {
                    await viewModel.analyzeImage(image)
                }
            }
            .frame(width: 200)
        }
        .padding(FuelTheme.Spacing.xxl)
    }
}
