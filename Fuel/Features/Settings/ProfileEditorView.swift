import SwiftUI
import SwiftData

struct ProfileEditorView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var displayName = ""
    @State private var email = ""
    @State private var biologicalSex: BiologicalSex = .other
    @State private var birthDate = Date.now
    @State private var heightCm: Double = 170
    @State private var weightKg: Double = 70
    @State private var activityLevel: ActivityLevel = .moderatelyActive
    @State private var unitSystem: UnitSystem = .metric

    var body: some View {
        Form {
            Section("Personal Info") {
                TextField("Display Name", text: $displayName)
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
            }

            Section("Body") {
                Picker("Biological Sex", selection: $biologicalSex) {
                    ForEach(BiologicalSex.allCases, id: \.self) { sex in
                        Text(sex.rawValue.capitalized).tag(sex)
                    }
                }

                DatePicker("Birth Date", selection: $birthDate, in: ...Date.now, displayedComponents: .date)

                HStack {
                    Text("Height")
                    Spacer()
                    TextField("170", value: $heightCm, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 80)
                    Text("cm")
                        .foregroundStyle(Color.fuelSecondaryText)
                }

                HStack {
                    Text("Weight")
                    Spacer()
                    TextField("70", value: $weightKg, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 80)
                    Text("kg")
                        .foregroundStyle(Color.fuelSecondaryText)
                }
            }

            Section("Activity") {
                Picker("Activity Level", selection: $activityLevel) {
                    ForEach(ActivityLevel.allCases, id: \.self) { level in
                        Text(level.displayName).tag(level)
                    }
                }
            }

            Section("Units") {
                Picker("Unit System", selection: $unitSystem) {
                    Text("Metric").tag(UnitSystem.metric)
                    Text("Imperial").tag(UnitSystem.imperial)
                }
                .pickerStyle(.segmented)
            }
        }
        .navigationTitle("Edit Profile")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    saveProfile()
                }
                .fontWeight(.semibold)
            }
        }
        .onAppear {
            loadProfile()
        }
    }

    private func loadProfile() {
        let dataService = DataService(modelContext: modelContext)
        if let profile = dataService.getProfile() {
            biologicalSex = profile.biologicalSex
            birthDate = profile.birthDate
            heightCm = profile.heightCm
            weightKg = profile.currentWeightKg
            activityLevel = profile.activityLevel
            unitSystem = profile.unitSystem
        }
        let user = dataService.getOrCreateUser()
        displayName = user.displayName
        email = user.email
    }

    private func saveProfile() {
        let dataService = DataService(modelContext: modelContext)
        let user = dataService.getOrCreateUser()
        user.displayName = displayName
        user.email = email
        dataService.updateUser(user)

        if let profile = dataService.getProfile() {
            profile.biologicalSex = biologicalSex
            profile.birthDate = birthDate
            profile.heightCm = heightCm
            profile.currentWeightKg = weightKg
            profile.activityLevel = activityLevel
            profile.unitSystem = unitSystem
            try? modelContext.save()
        }

        HapticManager.shared.success()
        dismiss()
    }
}
