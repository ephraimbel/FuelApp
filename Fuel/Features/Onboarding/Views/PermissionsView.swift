import SwiftUI

struct PermissionsView: View {
    @Environment(OnboardingViewModel.self) private var viewModel
    @State private var cameraGranted = false
    @State private var notificationsGranted = false

    let onComplete: () -> Void

    var body: some View {
        VStack(spacing: FuelTheme.Spacing.xxl) {
            Spacer()

            // Header
            VStack(spacing: FuelTheme.Spacing.sm) {
                Image(systemName: "checkmark.shield.fill")
                    .font(.system(size: 48))
                    .foregroundStyle(Color.fuelGreen)
                    .fadeIn()

                Text("Almost Done!")
                    .font(FuelTheme.Typography.title1)
                    .foregroundStyle(Color.fuelPrimaryText)
                    .fadeIn(delay: 0.1)

                Text("Enable these for the best experience")
                    .font(FuelTheme.Typography.body)
                    .foregroundStyle(Color.fuelSecondaryText)
                    .fadeIn(delay: 0.2)
            }

            // Permission cards
            VStack(spacing: FuelTheme.Spacing.md) {
                permissionCard(
                    icon: "camera.fill",
                    title: "Camera Access",
                    description: "Scan food with AI for instant nutrition info",
                    isGranted: cameraGranted
                ) {
                    // Request camera permission
                    cameraGranted = true
                    HapticManager.shared.success()
                }

                permissionCard(
                    icon: "bell.fill",
                    title: "Notifications",
                    description: "Get meal reminders to stay on track",
                    isGranted: notificationsGranted
                ) {
                    notificationsGranted = true
                    viewModel.data.notificationsEnabled = true
                    HapticManager.shared.success()
                }
            }
            .fadeIn(delay: 0.3)

            Spacer()

            VStack(spacing: FuelTheme.Spacing.md) {
                PrimaryButton(title: "Let's Go!") {
                    HapticManager.shared.success()
                    onComplete()
                }

                Button("I'll set up later") {
                    onComplete()
                }
                .font(FuelTheme.Typography.subheadline)
                .foregroundStyle(Color.fuelSecondaryText)
            }
        }
        .padding(.horizontal, FuelTheme.Spacing.xl)
    }

    private func permissionCard(
        icon: String,
        title: String,
        description: String,
        isGranted: Bool,
        action: @escaping () -> Void
    ) -> some View {
        HStack(spacing: FuelTheme.Spacing.lg) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundStyle(isGranted ? Color.fuelGreen : Color.fuelSecondaryText)
                .frame(width: 44, height: 44)
                .background(
                    Circle()
                        .fill(isGranted ? Color.fuelGreen.opacity(0.12) : Color.fuelSecondaryBackground)
                )

            VStack(alignment: .leading, spacing: FuelTheme.Spacing.xxs) {
                Text(title)
                    .font(FuelTheme.Typography.headline)
                    .foregroundStyle(Color.fuelPrimaryText)

                Text(description)
                    .font(FuelTheme.Typography.caption1)
                    .foregroundStyle(Color.fuelSecondaryText)
            }

            Spacer()

            if isGranted {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 24))
                    .foregroundStyle(Color.fuelGreen)
            } else {
                Button("Enable") {
                    action()
                }
                .font(FuelTheme.Typography.footnote)
                .foregroundStyle(.white)
                .padding(.horizontal, FuelTheme.Spacing.md)
                .padding(.vertical, FuelTheme.Spacing.sm)
                .background(Color.fuelGreen)
                .clipShape(Capsule())
            }
        }
        .padding(FuelTheme.Spacing.lg)
        .background(Color.fuelCardBackground)
        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.lg))
        .fuelShadow(FuelTheme.Shadow.sm)
    }
}

#Preview {
    PermissionsView {}
        .environment(OnboardingViewModel())
}
