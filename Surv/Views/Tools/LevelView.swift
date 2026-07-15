import SwiftUI

struct LevelView: View {
    @EnvironmentObject private var sensors: SensorService

    private var rollDegrees: Double { sensors.roll * 180 / .pi }
    private var pitchDegrees: Double { sensors.pitch * 180 / .pi }
    private var isLevel: Bool { abs(rollDegrees) < 1 && abs(pitchDegrees) < 1 }

    var body: some View {
        VStack(spacing: 28) {
            Spacer()
            GeometryReader { proxy in
                let maxOffset = min(proxy.size.width, proxy.size.height) * 0.36
                ZStack {
                    Circle()
                        .fill(SurvTheme.surface)
                    Circle()
                        .stroke(.white.opacity(0.14), lineWidth: 1)
                    Circle()
                        .stroke(.white.opacity(0.18), lineWidth: 1)
                        .frame(width: proxy.size.width * 0.48)
                    Rectangle()
                        .fill(.white.opacity(0.15))
                        .frame(height: 1)
                    Rectangle()
                        .fill(.white.opacity(0.15))
                        .frame(width: 1)
                    Circle()
                        .fill(isLevel ? SurvTheme.success : SurvTheme.accent)
                        .frame(width: 58, height: 58)
                        .shadow(color: (isLevel ? SurvTheme.success : SurvTheme.accent).opacity(0.35), radius: 12)
                        .offset(
                            x: min(max(CGFloat(rollDegrees / 45), -1), 1) * maxOffset,
                            y: min(max(CGFloat(pitchDegrees / 45), -1), 1) * maxOffset
                        )
                        .animation(.interactiveSpring(response: 0.18, dampingFraction: 0.75), value: rollDegrees)
                        .animation(.interactiveSpring(response: 0.18, dampingFraction: 0.75), value: pitchDegrees)
                }
            }
            .aspectRatio(1, contentMode: .fit)
            .frame(maxWidth: 430)

            HStack(spacing: 36) {
                angleMetric(title: "Pitch", value: pitchDegrees)
                angleMetric(title: "Roll", value: rollDegrees)
            }
            Text(isLevel ? "Level" : "Move the bubble to center")
                .font(.headline)
                .foregroundStyle(isLevel ? SurvTheme.success : .secondary)
            Spacer()
        }
        .padding()
        .navigationTitle("Bubble Level")
        .navigationBarTitleDisplayMode(.inline)
        .fieldBackground()
    }

    private func angleMetric(title: String, value: Double) -> some View {
        VStack(spacing: 4) {
            Text(String(format: "%+.1f°", value))
                .font(.title2.bold().monospacedDigit())
            Text(title).font(.caption).foregroundStyle(.secondary)
        }
    }
}
