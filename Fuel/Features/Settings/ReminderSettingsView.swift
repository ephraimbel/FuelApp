import SwiftUI

struct ReminderSettingsView: View {
    @State private var breakfastReminder = true
    @State private var lunchReminder = true
    @State private var dinnerReminder = true
    @State private var breakfastTime = Calendar.current.date(from: DateComponents(hour: 8, minute: 0)) ?? .now
    @State private var lunchTime = Calendar.current.date(from: DateComponents(hour: 12, minute: 30)) ?? .now
    @State private var dinnerTime = Calendar.current.date(from: DateComponents(hour: 18, minute: 30)) ?? .now
    @State private var weightReminder = false
    @State private var weightReminderTime = Calendar.current.date(from: DateComponents(hour: 7, minute: 0)) ?? .now

    var body: some View {
        Form {
            Section("Meal Reminders") {
                Toggle("Breakfast", isOn: $breakfastReminder)
                if breakfastReminder {
                    DatePicker("Time", selection: $breakfastTime, displayedComponents: .hourAndMinute)
                }

                Toggle("Lunch", isOn: $lunchReminder)
                if lunchReminder {
                    DatePicker("Time", selection: $lunchTime, displayedComponents: .hourAndMinute)
                }

                Toggle("Dinner", isOn: $dinnerReminder)
                if dinnerReminder {
                    DatePicker("Time", selection: $dinnerTime, displayedComponents: .hourAndMinute)
                }
            }

            Section("Weight Tracking") {
                Toggle("Daily Weigh-in Reminder", isOn: $weightReminder)
                if weightReminder {
                    DatePicker("Time", selection: $weightReminderTime, displayedComponents: .hourAndMinute)
                }
            }

            Section {
                Text("Reminders help you stay consistent with your tracking. You can change these anytime.")
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(Color.fuelSecondaryText)
            }
        }
        .navigationTitle("Reminders")
        .navigationBarTitleDisplayMode(.inline)
    }
}
