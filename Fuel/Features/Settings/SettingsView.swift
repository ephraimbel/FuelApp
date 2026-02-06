import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(NavigationRouter.self) private var router
    @State private var viewModel = SettingsViewModel()

    var body: some View {
        List {
            // Profile section
            Section {
                Button {
                    router.navigate(to: .profileEditor)
                } label: {
                    HStack(spacing: FuelTheme.Spacing.md) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(Color.fuelGreen)

                        VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                            Text(viewModel.user?.displayName ?? "User")
                                .font(FuelTheme.Typography.headline)
                                .foregroundStyle(Color.fuelPrimaryText)

                            Text(viewModel.user?.email ?? "Set up your profile")
                                .font(FuelTheme.Typography.caption1)
                                .foregroundStyle(Color.fuelSecondaryText)
                        }

                        Spacer()

                        subscriptionBadge
                    }
                }
            }

            // Goals
            Section("Goals & Targets") {
                settingsRow(icon: "target", title: "Calorie & Macro Goals", color: .fuelGreen) {
                    router.navigate(to: .goalEditor)
                }
            }

            // Notifications
            Section("Notifications") {
                settingsRow(icon: "bell.fill", title: "Meal Reminders", color: .fuelInfo) {
                    router.navigate(to: .reminderSettings)
                }
            }

            // Subscription
            Section("Subscription") {
                settingsRow(icon: "crown.fill", title: "Manage Subscription", color: .streakAmber) {
                    router.navigate(to: .subscription)
                }
            }

            // About
            Section("About") {
                HStack {
                    Text("Version")
                    Spacer()
                    Text("1.0.0")
                        .foregroundStyle(Color.fuelSecondaryText)
                }
            }

            // Dev tools
            #if DEBUG
            Section("Developer") {
                Button("Reset Onboarding") {
                    viewModel.resetOnboarding()
                }
                .foregroundStyle(Color.fuelError)
            }
            #endif
        }
        .navigationTitle("Settings")
        .onAppear {
            viewModel.setup(modelContext: modelContext)
        }
    }

    private var subscriptionBadge: some View {
        Text(viewModel.subscriptionStatus == .premium ? "Premium" : "Free")
            .font(FuelTheme.Typography.caption2)
            .foregroundStyle(viewModel.subscriptionStatus == .premium ? .white : Color.fuelSecondaryText)
            .padding(.horizontal, FuelTheme.Spacing.sm)
            .padding(.vertical, FuelTheme.Spacing.xxs)
            .background(
                viewModel.subscriptionStatus == .premium
                    ? AnyShapeStyle(Color.fuelGreenGradient)
                    : AnyShapeStyle(Color.fuelSecondaryBackground)
            )
            .clipShape(Capsule())
    }

    private func settingsRow(icon: String, title: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: FuelTheme.Spacing.md) {
                Image(systemName: icon)
                    .font(.system(size: 16))
                    .foregroundStyle(color)
                    .frame(width: 28, height: 28)
                    .background(color.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 6))

                Text(title)
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelPrimaryText)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(Color.fuelTertiaryText)
            }
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
    .environment(NavigationRouter())
    .modelContainer(for: [User.self, UserProfile.self])
}
