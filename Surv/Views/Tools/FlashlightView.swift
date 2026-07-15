import SwiftUI

struct FlashlightView: View {
    @EnvironmentObject private var torch: TorchService
    @State private var sosTask: Task<Void, Never>?
    @State private var isSendingSOS = false

    var body: some View {
        VStack(spacing: 28) {
            Spacer()
            Button {
                stopSOS()
                torch.toggle()
            } label: {
                ZStack {
                    Circle()
                        .fill(torch.isOn ? Color.yellow : SurvTheme.surface)
                        .frame(width: 190, height: 190)
                        .shadow(color: torch.isOn ? .yellow.opacity(0.45) : .clear, radius: 32)
                    Image(systemName: torch.isOn ? "flashlight.on.fill" : "flashlight.off.fill")
                        .font(.system(size: 66, weight: .medium))
                        .foregroundStyle(torch.isOn ? .black : SurvTheme.sky)
                }
            }
            .buttonStyle(.plain)
            .accessibilityLabel(torch.isOn ? "Turn flashlight off" : "Turn flashlight on")

            Text(torch.isOn ? "Flashlight on" : "Tap to turn on")
                .font(.title2.bold())

            Button(isSendingSOS ? "Stop SOS" : "Signal SOS") {
                isSendingSOS ? stopSOS() : startSOS()
            }
            .buttonStyle(.borderedProminent)
            .tint(isSendingSOS ? .red : SurvTheme.accent)
            .foregroundStyle(.black)
            .controlSize(.large)

            if !torch.isAvailable {
                Text("The torch is unavailable on this device.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .padding()
        .navigationTitle("Flashlight")
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear {
            stopSOS()
            torch.setEnabled(false)
        }
        .fieldBackground()
    }

    private func startSOS() {
        isSendingSOS = true
        sosTask = Task { @MainActor in
            // International Morse SOS: three short, three long, three short.
            let pattern: [UInt64] = [200, 200, 200, 600, 600, 600, 200, 200, 200]
            for (index, duration) in pattern.enumerated() {
                guard !Task.isCancelled else { break }
                torch.setEnabled(true)
                try? await Task.sleep(nanoseconds: duration * 1_000_000)
                torch.setEnabled(false)
                let gap: UInt64 = index == 2 || index == 5 ? 600 : 200
                try? await Task.sleep(nanoseconds: gap * 1_000_000)
            }
            isSendingSOS = false
            torch.setEnabled(false)
        }
    }

    private func stopSOS() {
        sosTask?.cancel()
        sosTask = nil
        isSendingSOS = false
        torch.setEnabled(false)
    }
}
