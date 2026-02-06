import SwiftUI

struct PrimaryButton: View {
    let title: String
    var icon: String? = nil
    var isLoading: Bool = false
    var isEnabled: Bool = true
    let action: () -> Void

    var body: some View {
        Button(action: {
            guard isEnabled, !isLoading else { return }
            HapticManager.shared.medium()
            action()
        }) {
            HStack(spacing: FuelTheme.Spacing.sm) {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    if let icon {
                        Image(systemName: icon)
                            .font(.system(size: 16, weight: .semibold))
                    }
                    Text(title)
                        .font(FuelTheme.Typography.headline)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(
                isEnabled
                    ? Color.fuelGreenGradient
                    : LinearGradient(colors: [.gray.opacity(0.3), .gray.opacity(0.3)], startPoint: .leading, endPoint: .trailing)
            )
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
            .fuelShadow(isEnabled ? FuelTheme.Shadow.md : FuelTheme.Shadow.sm)
        }
        .disabled(!isEnabled || isLoading)
        .animation(FuelTheme.Animation.quick, value: isEnabled)
        .animation(FuelTheme.Animation.quick, value: isLoading)
    }
}

struct SecondaryButton: View {
    let title: String
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: {
            HapticManager.shared.light()
            action()
        }) {
            HStack(spacing: FuelTheme.Spacing.sm) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .semibold))
                }
                Text(title)
                    .font(FuelTheme.Typography.headline)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(Color.fuelSecondaryBackground)
            .foregroundStyle(Color.fuelGreen)
            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.xl))
            .overlay(
                RoundedRectangle(cornerRadius: FuelTheme.Radius.xl)
                    .stroke(Color.fuelGreen.opacity(0.3), lineWidth: 1)
            )
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        PrimaryButton(title: "Continue") {}
        PrimaryButton(title: "Loading", isLoading: true) {}
        PrimaryButton(title: "Disabled", isEnabled: false) {}
        SecondaryButton(title: "Secondary") {}
    }
    .padding()
}
