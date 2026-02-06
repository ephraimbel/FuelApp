import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: AppTab
    var onCameraTap: () -> Void

    private let tabs: [AppTab] = [.dashboard, .meals, .camera, .progress, .settings]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(tabs, id: \.rawValue) { tab in
                if tab == .camera {
                    cameraButton
                } else {
                    tabButton(for: tab)
                }
            }
        }
        .frame(height: FuelTheme.TabBar.height)
        .background {
            Rectangle()
                .fill(.ultraThinMaterial)
                .overlay(alignment: .top) {
                    Divider()
                }
                .ignoresSafeArea()
        }
    }

    private func tabButton(for tab: AppTab) -> some View {
        Button {
            HapticManager.shared.selection()
            withAnimation(FuelTheme.Animation.quick) {
                selectedTab = tab
            }
        } label: {
            VStack(spacing: FuelTheme.Spacing.xxs) {
                Image(systemName: tab.icon)
                    .font(.system(size: 20, weight: selectedTab == tab ? .semibold : .regular))
                    .symbolEffect(.bounce, value: selectedTab == tab)

                Text(tab.title)
                    .font(FuelTheme.Typography.caption2)
            }
            .foregroundStyle(selectedTab == tab ? Color.fuelGreen : Color.fuelTertiaryText)
            .frame(maxWidth: .infinity)
        }
    }

    private var cameraButton: some View {
        Button {
            HapticManager.shared.medium()
            onCameraTap()
        } label: {
            ZStack {
                Circle()
                    .fill(Color.fuelGreenGradient)
                    .frame(width: FuelTheme.TabBar.fabSize, height: FuelTheme.TabBar.fabSize)
                    .fuelShadow(FuelTheme.Shadow.md)

                Image(systemName: "camera.fill")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .offset(y: -12)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    VStack {
        Spacer()
        CustomTabBar(selectedTab: .constant(.dashboard)) {}
    }
}
