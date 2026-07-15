import CoreLocation
import SwiftUI

struct AstronomyView: View {
    @EnvironmentObject private var sensors: SensorService
    @State private var selectedDate = Date()

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                DatePicker("Day", selection: $selectedDate, displayedComponents: .date)
                    .datePickerStyle(.compact)
                    .padding(.horizontal, 4)

                if let coordinate = sensors.location?.coordinate {
                    TimelineView(.periodic(from: .now, by: 60)) { context in
                        astronomyContent(coordinate: coordinate, now: context.date)
                    }
                } else {
                    SensorUnavailableView(
                        icon: "location.slash.fill",
                        title: "Location needed",
                        detail: "Sunrise and sunset are calculated entirely on-device, but they need your latitude and longitude.",
                        actionTitle: "Allow location",
                        action: sensors.requestLocationAccess
                    )
                }
            }
            .padding()
        }
        .navigationTitle("Astronomy")
        .fieldBackground()
    }

    @ViewBuilder
    private func astronomyContent(coordinate: CLLocationCoordinate2D, now: Date) -> some View {
        let solar = AstronomyCalculator.solarDay(for: selectedDate, coordinate: coordinate)
        let moon = AstronomyCalculator.moonPhase(on: selectedDate)

        FieldCard {
            VStack(spacing: 18) {
                if let sunrise = solar.sunrise, let sunset = solar.sunset {
                    SunPathView(sunrise: sunrise, sunset: sunset, now: now)
                        .frame(height: 160)
                    Text(daylightSummary(sunrise: sunrise, sunset: sunset, now: now))
                        .font(.headline)
                } else {
                    Text("The sun does not cross the horizon at this location on the selected date.")
                        .foregroundStyle(.secondary)
                }
            }
        }

        FieldCard {
            SectionHeading(title: "Sun")
            HStack(spacing: 8) {
                SolarMetric(title: "Rise", date: solar.sunrise)
                SolarMetric(title: "Noon", date: solar.solarNoon)
                SolarMetric(title: "Set", date: solar.sunset)
            }
            .padding(.top, 12)
        }

        FieldCard {
            HStack(spacing: 16) {
                Image(systemName: moon.symbol)
                    .font(.system(size: 44))
                    .foregroundStyle(SurvTheme.sky)
                VStack(alignment: .leading, spacing: 4) {
                    Text("Moon").font(.caption).foregroundStyle(.secondary)
                    Text(moon.name).font(.title3.bold())
                    Text("\(Int((moon.illumination * 100).rounded()))% illuminated")
                        .font(.subheadline).foregroundStyle(.secondary)
                }
                Spacer()
            }
        }
    }

    private func daylightSummary(sunrise: Date, sunset: Date, now: Date) -> String {
        let isToday = Calendar.current.isDate(selectedDate, inSameDayAs: now)
        if isToday, now < sunset, now > sunrise {
            let remaining = sunset.timeIntervalSince(now)
            return "\(remaining.formattedDuration) until sunset"
        }
        let duration = sunset.timeIntervalSince(sunrise)
        return "\(duration.formattedDuration) of daylight"
    }
}

private struct SolarMetric: View {
    let title: String
    let date: Date?

    var body: some View {
        VStack(spacing: 4) {
            Text(date?.formatted(date: .omitted, time: .shortened) ?? "—")
                .font(.headline.monospacedDigit())
            Text(title).font(.caption).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct SunPathView: View {
    let sunrise: Date
    let sunset: Date
    let now: Date

    private var progress: Double {
        guard sunset > sunrise else { return 0 }
        return min(1, max(0, now.timeIntervalSince(sunrise) / sunset.timeIntervalSince(sunrise)))
    }

    var body: some View {
        GeometryReader { proxy in
            let width = proxy.size.width
            let height = proxy.size.height
            let inset: CGFloat = 18
            let horizon = height - 28
            let usableWidth = width - inset * 2
            let positionProgress = CGFloat(progress)

            ZStack {
                Path { path in
                    path.move(to: CGPoint(x: inset, y: horizon))
                    path.addQuadCurve(
                        to: CGPoint(x: width - inset, y: horizon),
                        control: CGPoint(x: width / 2, y: -height * 0.30)
                    )
                }
                .stroke(SurvTheme.accent.opacity(0.35), style: StrokeStyle(lineWidth: 3, dash: [5, 5]))

                Rectangle()
                    .fill(.white.opacity(0.16))
                    .frame(height: 1)
                    .position(x: width / 2, y: horizon)

                let x = inset + usableWidth * positionProgress
                let normalized = positionProgress * 2 - 1
                let y = horizon - (1 - normalized * normalized) * (horizon - 12)
                Image(systemName: "sun.max.fill")
                    .font(.title)
                    .foregroundStyle(.yellow)
                    .position(x: x, y: y)
                    .shadow(color: .yellow.opacity(0.45), radius: 12)

                Text("Sunrise")
                    .font(.caption2).foregroundStyle(.secondary)
                    .position(x: inset + 20, y: horizon + 16)
                Text("Sunset")
                    .font(.caption2).foregroundStyle(.secondary)
                    .position(x: width - inset - 20, y: horizon + 16)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Sun path from \(sunrise.formatted(date: .omitted, time: .shortened)) to \(sunset.formatted(date: .omitted, time: .shortened))")
    }
}

private extension TimeInterval {
    var formattedDuration: String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute]
        formatter.unitsStyle = .abbreviated
        return formatter.string(from: max(0, self)) ?? "—"
    }
}
