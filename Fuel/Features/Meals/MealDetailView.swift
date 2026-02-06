import SwiftUI
import SwiftData

struct MealDetailView: View {
    let mealId: UUID
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var meal: MealEntry?

    var body: some View {
        ScrollView {
            if let meal {
                VStack(spacing: FuelTheme.Spacing.xl) {
                    // Image
                    if let imageData = meal.imageData, let uiImage = UIImage(data: imageData) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 240)
                            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
                    }

                    // Info
                    VStack(spacing: FuelTheme.Spacing.sm) {
                        Text(meal.name)
                            .font(FuelTheme.Typography.title1)
                            .foregroundStyle(Color.fuelPrimaryText)

                        HStack(spacing: FuelTheme.Spacing.md) {
                            Label(meal.mealType.displayName, systemImage: meal.mealType.icon)
                            Text("·")
                            Text(meal.loggedAt.formatted(date: .abbreviated, time: .shortened))
                        }
                        .font(FuelTheme.Typography.caption1)
                        .foregroundStyle(Color.fuelSecondaryText)

                        if meal.portionMultiplier != 1.0 {
                            Text("Portion: \(meal.portionMultiplier, specifier: "%.2f")x")
                                .font(FuelTheme.Typography.caption1)
                                .foregroundStyle(Color.fuelGreen)
                        }
                    }

                    // Nutrition
                    MacroRow(
                        calories: meal.adjustedCalories,
                        protein: meal.adjustedProtein,
                        carbs: meal.adjustedCarbs,
                        fat: meal.adjustedFat
                    )
                    .padding(FuelTheme.Spacing.lg)
                    .background(Color.fuelCardBackground)
                    .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))

                    // Source badge
                    HStack {
                        Label(meal.source.rawValue.capitalized, systemImage: sourceIcon(meal.source))
                            .font(FuelTheme.Typography.caption1)
                            .foregroundStyle(Color.fuelSecondaryText)
                            .padding(.horizontal, FuelTheme.Spacing.md)
                            .padding(.vertical, FuelTheme.Spacing.sm)
                            .background(Color.fuelSecondaryBackground)
                            .clipShape(Capsule())

                        Spacer()
                    }

                    // Notes
                    if !meal.notes.isEmpty {
                        VStack(alignment: .leading, spacing: FuelTheme.Spacing.xs) {
                            Text("Notes")
                                .font(FuelTheme.Typography.headline)
                                .foregroundStyle(Color.fuelPrimaryText)

                            Text(meal.notes)
                                .font(FuelTheme.Typography.body)
                                .foregroundStyle(Color.fuelSecondaryText)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    // Delete button
                    Button(role: .destructive) {
                        let dataService = DataService(modelContext: modelContext)
                        dataService.deleteMealEntry(meal)
                        dismiss()
                    } label: {
                        Label("Delete Meal", systemImage: "trash")
                            .font(FuelTheme.Typography.headline)
                            .foregroundStyle(Color.fuelError)
                    }
                    .padding(.top, FuelTheme.Spacing.lg)
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .padding(.top, FuelTheme.Spacing.md)
            } else {
                Text("Meal not found")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .padding(.top, FuelTheme.Spacing.xxxl)
            }
        }
        .background(Color.fuelBackground)
        .navigationTitle("Meal Details")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadMeal()
        }
    }

    private func loadMeal() {
        let descriptor = FetchDescriptor<MealEntry>(
            predicate: #Predicate<MealEntry> { entry in
                entry.id == mealId
            }
        )
        meal = try? modelContext.fetch(descriptor).first
    }

    private func sourceIcon(_ source: MealSource) -> String {
        switch source {
        case .aiScan: return "sparkles"
        case .manual: return "pencil"
        case .quickAdd: return "bolt.fill"
        case .barcode: return "barcode.viewfinder"
        }
    }
}
