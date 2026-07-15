import AVFoundation
import Combine
import Foundation

@MainActor
final class TorchService: ObservableObject {
    @Published private(set) var isOn = false
    @Published private(set) var isAvailable = true

    func toggle() {
        setEnabled(!isOn)
    }

    func setEnabled(_ enabled: Bool) {
        guard let device = AVCaptureDevice.default(for: .video), device.hasTorch else {
            isAvailable = false
            isOn = false
            return
        }

        do {
            try device.lockForConfiguration()
            if enabled {
                try device.setTorchModeOn(level: min(AVCaptureDevice.maxAvailableTorchLevel, 0.7))
            } else {
                device.torchMode = .off
            }
            device.unlockForConfiguration()
            isOn = enabled
            isAvailable = true
        } catch {
            isOn = false
            isAvailable = false
        }
    }
}
