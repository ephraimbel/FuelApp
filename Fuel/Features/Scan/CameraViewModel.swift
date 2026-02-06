import SwiftUI
import AVFoundation

@Observable
final class CameraViewModel: NSObject {
    var capturedImage: UIImage?
    var isAuthorized = false
    var isCaptureReady = false
    var flashMode: AVCaptureDevice.FlashMode = .off
    var showPhotoLibrary = false
    var error: String?

    private var session: AVCaptureSession?
    private var photoOutput: AVCapturePhotoOutput?

    var captureSession: AVCaptureSession? { session }

    override init() {
        super.init()
        checkPermission()
    }

    func checkPermission() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            isAuthorized = true
            setupSession()
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
                DispatchQueue.main.async {
                    self?.isAuthorized = granted
                    if granted { self?.setupSession() }
                }
            }
        default:
            isAuthorized = false
        }
    }

    private func setupSession() {
        let session = AVCaptureSession()
        session.sessionPreset = .photo

        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
              let input = try? AVCaptureDeviceInput(device: device) else {
            error = "Camera not available"
            return
        }

        if session.canAddInput(input) {
            session.addInput(input)
        }

        let output = AVCapturePhotoOutput()
        if session.canAddOutput(output) {
            session.addOutput(output)
            self.photoOutput = output
        }

        self.session = session
        isCaptureReady = true

        DispatchQueue.global(qos: .userInitiated).async {
            session.startRunning()
        }
    }

    func capturePhoto() {
        guard let photoOutput else { return }
        HapticManager.shared.heavy()

        let settings = AVCapturePhotoSettings()
        settings.flashMode = flashMode
        photoOutput.capturePhoto(with: settings, delegate: self)
    }

    func toggleFlash() {
        HapticManager.shared.light()
        flashMode = flashMode == .off ? .on : .off
    }

    func reset() {
        capturedImage = nil
    }

    func stopSession() {
        session?.stopRunning()
    }
}

extension CameraViewModel: AVCapturePhotoCaptureDelegate {
    func photoOutput(_ output: AVCapturePhotoOutput, didFinishProcessingPhoto photo: AVCapturePhoto, error: Error?) {
        if let error {
            self.error = error.localizedDescription
            return
        }

        guard let data = photo.fileDataRepresentation(),
              let image = UIImage(data: data) else {
            self.error = "Failed to process photo"
            return
        }

        DispatchQueue.main.async {
            self.capturedImage = image
        }
    }
}
