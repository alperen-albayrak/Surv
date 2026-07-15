import Charts
import SwiftUI

struct WeatherView: View {
    @EnvironmentObject private var store: AppStore
    @EnvironmentObject private var sensors: SensorService

    private var trend: PressureTrend {
        OutdoorMath.pressureTrend(samples: store.pressureHistory)
    }

    private var pressureFloor: Double {
        (store.pressureHistory.map(\.hectopascals).min() ?? 1_000) - 1
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                forecastHeader

                if store.pressureHistory.isEmpty {
                    SensorUnavailableView(
                        icon: "barometer",
                        title: "Waiting for barometer",
                        detail: "Pressure readings will appear here when they are available. Some iPhone and iPad models do not include a barometer."
                    )
                } else {
                    pressureChart
                    pressureDetails
                }

                FieldCard {
                    Label("How to read this", systemImage: "info.circle.fill")
                        .font(.headline)
                        .foregroundStyle(SurvTheme.sky)
                    Text("A rapid pressure drop can accompany worsening weather, while rising pressure can accompany clearing conditions. Local terrain and altitude changes also affect the reading—use this as one clue, not a forecast guarantee.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.top, 6)
                }
            }
            .padding()
        }
        .navigationTitle("Weather")
        .fieldBackground()
    }

    private var forecastHeader: some View {
        FieldCard {
            HStack(spacing: 15) {
                Image(systemName: trend.symbol)
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(forecastColor)
                    .frame(width: 54, height: 54)
                    .background(forecastColor.opacity(0.14), in: Circle())
                VStack(alignment: .leading, spacing: 3) {
                    Text(forecastTitle).font(.title3.bold())
                    Text(trend.detail).font(.subheadline.monospacedDigit()).foregroundStyle(.secondary)
                }
                Spacer()
            }
        }
    }

    private var pressureChart: some View {
        FieldCard {
            SectionHeading(title: "Pressure", subtitle: "Stored locally for up to 48 hours")
            Chart(store.pressureHistory) { sample in
                LineMark(
                    x: .value("Time", sample.date),
                    y: .value("Pressure", sample.hectopascals)
                )
                .interpolationMethod(.catmullRom)
                .foregroundStyle(SurvTheme.sky)
                AreaMark(
                    x: .value("Time", sample.date),
                    yStart: .value("Chart floor", pressureFloor),
                    yEnd: .value("Pressure", sample.hectopascals)
                )
                .interpolationMethod(.catmullRom)
                .foregroundStyle(
                    LinearGradient(
                        colors: [SurvTheme.sky.opacity(0.35), SurvTheme.sky.opacity(0.02)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                PointMark(
                    x: .value("Time", sample.date),
                    y: .value("Pressure", sample.hectopascals)
                )
                .foregroundStyle(SurvTheme.sky)
            }
            .chartYAxis {
                AxisMarks(position: .leading)
            }
            .chartXAxis {
                AxisMarks(values: .automatic(desiredCount: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .frame(height: 230)
            .padding(.top, 12)
        }
    }

    private var pressureDetails: some View {
        FieldCard {
            VStack(spacing: 15) {
                MetricView(
                    icon: "barometer",
                    value: sensors.pressure.map { String(format: "%.1f hPa", $0) } ?? "—",
                    label: "Current pressure"
                )
                Divider()
                MetricView(icon: trend.symbol, value: trend.title, label: trend.detail)
                if let relativeAltitude = sensors.relativeAltitude {
                    Divider()
                    MetricView(
                        icon: "arrow.up.and.down",
                        value: String(format: "%+.1f m", relativeAltitude),
                        label: "Relative altitude this session"
                    )
                }
            }
        }
    }

    private var forecastTitle: String {
        switch trend {
        case .rising: return "Pressure is rising"
        case .steady: return "No major change"
        case .falling: return "Pressure is falling"
        case .unknown: return "Building a local trend"
        }
    }

    private var forecastColor: Color {
        switch trend {
        case .rising: return SurvTheme.success
        case .steady: return SurvTheme.sky
        case .falling: return SurvTheme.accent
        case .unknown: return .secondary
        }
    }
}
