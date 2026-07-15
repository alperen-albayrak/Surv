import SwiftUI

struct WaterBoilTimerView: View {
    @EnvironmentObject private var sensors: SensorService
    @State private var startTime: Date?

    private var duration: TimeInterval {
        (sensors.location?.altitude ?? 0) > 1_981 ? 180 : 60
    }

    var body: some View {
        TimelineView(.periodic(from: .now, by: 0.25)) { context in
            let remaining = max(0, duration - (startTime.map { context.date.timeIntervalSince($0) } ?? 0))
            let progress = CGFloat(startTime == nil ? 0 : 1 - remaining / duration)
            VStack(spacing: 26) {
                Spacer()
                ZStack {
                    Circle()
                        .stroke(SurvTheme.surface, lineWidth: 18)
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(SurvTheme.accent, style: StrokeStyle(lineWidth: 18, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                    VStack(spacing: 5) {
                        Image(systemName: "drop.degreesign.fill")
                            .font(.title)
                            .foregroundStyle(SurvTheme.sky)
                        Text(formatTime(remaining))
                            .font(.system(size: 42, weight: .bold, design: .rounded).monospacedDigit())
                    }
                }
                .frame(width: 230, height: 230)

                Text(duration == 180 ? "High-altitude boil" : "Rolling boil")
                    .font(.title3.bold())
                Text(duration == 180 ? "3 minutes above 1,981 m (6,500 ft)" : "1 minute at lower elevations")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Button(startTime == nil || remaining == 0 ? "Start timer" : "Reset") {
                    startTime = startTime == nil || remaining == 0 ? context.date : nil
                }
                .buttonStyle(PrimaryButtonStyle())

                FieldCard {
                    Text("Start after water reaches a rolling boil. This timer follows standard emergency disinfection guidance; chemical contamination is not removed by boiling.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Water Boil Timer")
        .navigationBarTitleDisplayMode(.inline)
        .fieldBackground()
    }

    private func formatTime(_ seconds: TimeInterval) -> String {
        let value = Int(ceil(seconds))
        return String(format: "%d:%02d", value / 60, value % 60)
    }
}
