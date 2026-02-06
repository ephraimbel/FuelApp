import SwiftUI

struct AccountCreationView: View {
    @Environment(OnboardingViewModel.self) private var viewModel
    @State private var password = ""
    @State private var showPassword = false
    @FocusState private var focusedField: Field?

    enum Field {
        case name, email, password
    }

    var body: some View {
        @Bindable var viewModel = viewModel

        ScrollView {
            VStack(spacing: FuelTheme.Spacing.xxl) {
                // Header
                VStack(spacing: FuelTheme.Spacing.sm) {
                    Text("Create Your Account")
                        .font(FuelTheme.Typography.title1)
                        .foregroundStyle(Color.fuelPrimaryText)

                    Text("Save your progress and sync across devices")
                        .font(FuelTheme.Typography.body)
                        .foregroundStyle(Color.fuelSecondaryText)
                        .multilineTextAlignment(.center)
                }
                .fadeIn()

                // Form fields
                VStack(spacing: FuelTheme.Spacing.lg) {
                    // Name
                    VStack(alignment: .leading, spacing: FuelTheme.Spacing.xs) {
                        Text("Display Name")
                            .font(FuelTheme.Typography.caption1)
                            .foregroundStyle(Color.fuelSecondaryText)

                        TextField("Your name", text: $viewModel.data.displayName)
                            .font(FuelTheme.Typography.body)
                            .padding(FuelTheme.Spacing.md)
                            .background(Color.fuelSecondaryBackground)
                            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))
                            .focused($focusedField, equals: .name)
                    }

                    // Email
                    VStack(alignment: .leading, spacing: FuelTheme.Spacing.xs) {
                        Text("Email")
                            .font(FuelTheme.Typography.caption1)
                            .foregroundStyle(Color.fuelSecondaryText)

                        TextField("you@example.com", text: $viewModel.data.email)
                            .font(FuelTheme.Typography.body)
                            .keyboardType(.emailAddress)
                            .textContentType(.emailAddress)
                            .autocorrectionDisabled()
                            .textInputAutocapitalization(.never)
                            .padding(FuelTheme.Spacing.md)
                            .background(Color.fuelSecondaryBackground)
                            .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))
                            .focused($focusedField, equals: .email)
                    }

                    // Password
                    VStack(alignment: .leading, spacing: FuelTheme.Spacing.xs) {
                        Text("Password")
                            .font(FuelTheme.Typography.caption1)
                            .foregroundStyle(Color.fuelSecondaryText)

                        HStack {
                            if showPassword {
                                TextField("Min 8 characters", text: $password)
                            } else {
                                SecureField("Min 8 characters", text: $password)
                            }

                            Button {
                                showPassword.toggle()
                            } label: {
                                Image(systemName: showPassword ? "eye.slash" : "eye")
                                    .foregroundStyle(Color.fuelSecondaryText)
                            }
                        }
                        .font(FuelTheme.Typography.body)
                        .padding(FuelTheme.Spacing.md)
                        .background(Color.fuelSecondaryBackground)
                        .clipShape(RoundedRectangle(cornerRadius: FuelTheme.Radius.md))
                        .focused($focusedField, equals: .password)
                    }
                }
                .fadeIn(delay: 0.2)

                Spacer(minLength: FuelTheme.Spacing.xxl)

                VStack(spacing: FuelTheme.Spacing.md) {
                    PrimaryButton(title: "Create Account", isEnabled: viewModel.canProceed) {
                        focusedField = nil
                        viewModel.nextStep()
                    }

                    Button("Skip for now") {
                        viewModel.nextStep()
                    }
                    .font(FuelTheme.Typography.subheadline)
                    .foregroundStyle(Color.fuelSecondaryText)
                }
            }
            .padding(.horizontal, FuelTheme.Spacing.xl)
            .padding(.top, FuelTheme.Spacing.xxl)
        }
        .scrollDismissesKeyboard(.interactively)
    }
}

#Preview {
    AccountCreationView()
        .environment(OnboardingViewModel())
}
