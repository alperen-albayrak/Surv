import SwiftUI

struct LightningDistanceView: View {
    @State private var flashTime: Date?
    @State private var measuredSeconds: TimeInterval?

    var body: some View {
        TimelineView(.periodic(from: .now, by: 0.1)) { context in
            VStack(spacing: 24) {
                Spacer()
                Image(systemName: "cloud.bolt.rain.fill")
                    .font(.system(size: 74))
                    .foregroundStyle(SurvTheme.sky, .yellow)

                if let measuredSeconds {
                    Text(formatDistance(seconds: measuredSeconds))
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                    Text("estimated strike distance")
                        .foregroundStyle(.secondary)
                } else if let flashTime {
                    Text(context.date.timeIntervalSince(flashTime).formatted(.number.precision(.fractionLength(1))) + " s")
                        .font(.system(size: 44, weight: .bold, design: .rounded).monospacedDigit())
                    Text("Tap when you hear thunder")
                        .foregroundStyle(.secondary)
                } else {
                    Text("Ready")
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                    Text("Tap at the flash, then again at thunder")
                        .foregroundStyle(.secondary)
                }

                Button(buttonTitle) {
                    handleTap(now: context.date)
                }
                .buttonStyle(PrimaryButtonStyle())
                .padding(.top, 12)

                FieldCard {
                    Label("Seek shelter immediately if thunder is audible. Lightning can strike well outside the rain area.", systemImage: "exclamationmark.triangle.fill")
                        .font(.subheadline)
                        .foregroundStyle(SurvTheme.accent)
                }
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Lightning Distance")
        .navigationBarTitleDisplayMode(.inline)
        .fieldBackground()
    }

    private var buttonTitle: String {
        if measuredSeconds != nil { return "Measure again" }
        return flashTime == nil ? "I saw a flash" : "I heard thunder"
    }

    private func handleTap(now: Date) {
        if measuredSeconds != nil {
            measuredSeconds = nil
            flashTime = now
        } else if let flashTime {
            measuredSeconds = max(0, now.timeIntervalSince(flashTime))
            self.flashTime = nil
        } else {
            flashTime = now
        }
    }

    private func formatDistance(seconds: TimeInterval) -> String {
        let meters = seconds * 343
        return OutdoorMath.formatDistance(meters)
    }
}
