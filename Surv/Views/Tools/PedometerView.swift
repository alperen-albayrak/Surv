import SwiftUI

struct PedometerView: View {
    @EnvironmentObject private var sensors: SensorService

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "figure.walk.motion")
                .font(.system(size: 72))
                .foregroundStyle(SurvTheme.sky)
            Text(sensors.stepsToday?.formatted() ?? "—")
                .font(.system(size: 60, weight: .bold, design: .rounded).monospacedDigit())
            Text("steps today")
                .font(.title3)
                .foregroundStyle(.secondary)
            FieldCard {
                VStack(spacing: 14) {
                    MetricView(
                        icon: "ruler",
                        value: sensors.stepsToday.map { OutdoorMath.formatDistance(Double($0) * 0.76) } ?? "—",
                        label: "Estimated distance"
                    )
                    Divider()
                    Text("Distance uses a general 0.76 m step length and is only an estimate. GPS or a measured stride is more accurate.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
        }
        .padding()
        .navigationTitle("Pedometer")
        .navigationBarTitleDisplayMode(.inline)
        .fieldBackground()
    }
}
