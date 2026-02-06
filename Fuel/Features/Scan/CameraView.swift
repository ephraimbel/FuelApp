import SwiftUI
import AVFoundation
import PhotosUI

struct CameraView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = CameraViewModel()
    @State private var showScanResult = false
    @State private var selectedPhotoItem: PhotosPickerItem?

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if viewModel.isAuthorized {
                cameraContent
            } else {
                permissionDeniedView
            }
        }
        .statusBarHidden(true)
        .sheet(isPresented: $showScanResult) {
            if let image = viewModel.capturedImage {
                ScanResultView(image: image)
            }
        }
        .onChange(of: viewModel.capturedImage) {
            if viewModel.capturedImage != nil {
                showScanResult = true
            }
        }
        .onChange(of: showScanResult) {
            if !showScanResult {
                viewModel.reset()
            }
        }
        .onChange(of: selectedPhotoItem) {
            if let item = selectedPhotoItem {
                Task {
                    if let data = try? await item.loadTransferable(type: Data.self),
                       let image = UIImage(data: data) {
                        viewModel.capturedImage = image
                    }
                }
            }
        }
        .onDisappear {
            viewModel.stopSession()
        }
    }

    // MARK: - Camera Content

    private var cameraContent: some View {
        ZStack {
            // Camera preview placeholder (AVCaptureSession would render here via UIViewRepresentable)
            CameraPreviewView(session: viewModel.captureSession)
                .ignoresSafeArea()

            // Controls overlay
            VStack {
                // Top bar
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .background(.ultraThinMaterial)
                            .clipShape(Circle())
                    }

                    Spacer()

                    Button {
                        viewModel.toggleFlash()
                    } label: {
                        Image(systemName: viewModel.flashMode == .on ? "bolt.fill" : "bolt.slash.fill")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                            .background(.ultraThinMaterial)
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, FuelTheme.Spacing.xl)
                .padding(.top, FuelTheme.Spacing.md)

                Spacer()

                // Hint text
                Text("Point camera at your food")
                    .font(FuelTheme.Typography.callout)
                    .foregroundStyle(.white.opacity(0.8))
                    .padding(.horizontal, FuelTheme.Spacing.lg)
                    .padding(.vertical, FuelTheme.Spacing.sm)
                    .background(.ultraThinMaterial)
                    .clipShape(Capsule())

                Spacer().frame(height: FuelTheme.Spacing.xl)

                // Bottom controls
                HStack(spacing: FuelTheme.Spacing.xxxl) {
                    // Photo library
                    PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                        Image(systemName: "photo.on.rectangle")
                            .font(.system(size: 24))
                            .foregroundStyle(.white)
                            .frame(width: 44, height: 44)
                    }

                    // Capture button
                    CaptureButton {
                        viewModel.capturePhoto()
                    }

                    // Spacer for balance
                    Color.clear.frame(width: 44, height: 44)
                }
                .padding(.bottom, FuelTheme.Spacing.xxxl)
            }
        }
    }

    private var permissionDeniedView: some View {
        VStack(spacing: FuelTheme.Spacing.xl) {
            Image(systemName: "camera.fill")
                .font(.system(size: 48))
                .foregroundStyle(Color.fuelSecondaryText)

            Text("Camera Access Required")
                .font(FuelTheme.Typography.title2)
                .foregroundStyle(.white)

            Text("Please enable camera access in Settings to scan food")
                .font(FuelTheme.Typography.body)
                .foregroundStyle(.white.opacity(0.7))
                .multilineTextAlignment(.center)

            PrimaryButton(title: "Open Settings") {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            }
            .frame(width: 200)

            Button("Close") { dismiss() }
                .foregroundStyle(.white.opacity(0.7))
        }
        .padding(FuelTheme.Spacing.xxl)
    }
}

// MARK: - Camera Preview UIViewRepresentable

struct CameraPreviewView: UIViewRepresentable {
    let session: AVCaptureSession?

    func makeUIView(context: Context) -> UIView {
        let view = UIView(frame: .zero)
        view.backgroundColor = .black

        if let session {
            let previewLayer = AVCaptureVideoPreviewLayer(session: session)
            previewLayer.videoGravity = .resizeAspectFill
            view.layer.addSublayer(previewLayer)

            DispatchQueue.main.async {
                previewLayer.frame = view.bounds
            }
        }

        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        if let layer = uiView.layer.sublayers?.first(where: { $0 is AVCaptureVideoPreviewLayer }) as? AVCaptureVideoPreviewLayer {
            DispatchQueue.main.async {
                layer.frame = uiView.bounds
            }
        }
    }
}
