import CoreLocation
import SwiftUI

struct CompassView: View {
    @EnvironmentObject private var store: AppStore
    @EnvironmentObject private var sensors: SensorService
    @State private var showingAddBeacon = false

    private var targetBearing: Double? {
        guard let location = sensors.location?.coordinate, let target = store.activeBeacon?.coordinate else { return nil }
        return OutdoorMath.bearing(from: location, to: target)
    }

    private var targetDistance: Double? {
        guard let location = sensors.location?.coordinate, let target = store.activeBeacon?.coordinate else { return nil }
        return OutdoorMath.distance(from: location, to: target)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 18) {
                headingSummary

                CompassDial(
                    heading: sensors.heading,
                    targetBearing: targetBearing
                )
                .frame(maxWidth: 430)
                .aspectRatio(1, contentMode: .fit)

                if let beacon = store.activeBeacon, let distance = targetDistance, let bearing = targetBearing {
                    navigationCard(beacon: beacon, distance: distance, bearing: bearing)
                } else {
                    FieldCard {
                        HStack(spacing: 12) {
                            Image(systemName: "mappin.and.ellipse")
                                .font(.title2)
                                .foregroundStyle(SurvTheme.accent)
                            VStack(alignment: .leading, spacing: 3) {
                                Text("No active beacon").font(.headline)
                                Text("Choose a saved place to show a return bearing.")
                                    .font(.subheadline).foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                metrics

                if sensors.authorizationStatus == .denied || sensors.authorizationStatus == .restricted {
                    SensorUnavailableView(
                        icon: "location.slash.fill",
                        title: "Location access is off",
                        detail: "Enable location access in Settings to save beacons and calculate distance. The compass can still work without it."
                    )
                }
            }
            .padding()
        }
        .navigationTitle("Navigate")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    showingAddBeacon = true
                } label: {
                    Label("Save this location", systemImage: "mappin.and.ellipse")
                }
                .disabled(sensors.location == nil)
            }
        }
        .sheet(isPresented: $showingAddBeacon) {
            NavigationStack {
                AddBeaconView(initialLocation: sensors.location)
            }
        }
        .fieldBackground()
    }

    private var headingSummary: some View {
        VStack(spacing: 4) {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text("\(Int(sensors.heading.rounded()))°")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .monospacedDigit()
                Text(OutdoorMath.cardinalDirection(for: sensors.heading))
                    .font(.title2.bold())
                    .foregroundStyle(SurvTheme.accent)
            }
            if let coordinate = sensors.location?.coordinate {
                Text(String(format: "%.5f, %.5f", coordinate.latitude, coordinate.longitude))
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.secondary)
                    .textSelection(.enabled)
            } else {
                Text("Waiting for location")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private func navigationCard(beacon: Beacon, distance: Double, bearing: Double) -> some View {
        FieldCard {
            HStack {
                Image(systemName: beacon.kind.symbol)
                    .font(.title2)
                    .foregroundStyle(SurvTheme.accent)
                    .frame(width: 36)
                VStack(alignment: .leading, spacing: 3) {
                    Text(beacon.name).font(.headline)
                    Text("\(OutdoorMath.formatDistance(distance)) · \(Int(bearing.rounded()))° \(OutdoorMath.cardinalDirection(for: bearing))")
                        .font(.subheadline.monospacedDigit())
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Button {
                    store.activeBeaconID = nil
                } label: {
                    Image(systemName: "xmark.circle.fill").font(.title2)
                }
                .tint(.secondary)
                .accessibilityLabel("Stop navigation")
            }
        }
    }

    private var metrics: some View {
        FieldCard {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 18) {
                MetricView(
                    icon: "mountain.2.fill",
                    value: sensors.location.map { OutdoorMath.formatAltitude($0.altitude) } ?? "—",
                    label: "Altitude"
                )
                MetricView(
                    icon: "speedometer",
                    value: sensors.location.map { max(0, $0.speed).formatted(.number.precision(.fractionLength(1))) + " m/s" } ?? "—",
                    label: "Speed"
                )
                MetricView(
                    icon: "figure.walk",
                    value: sensors.stepsToday?.formatted() ?? "—",
                    label: "Steps today"
                )
                MetricView(
                    icon: "scope",
                    value: sensors.location.map { "±\(Int($0.horizontalAccuracy.rounded())) m" } ?? "—",
                    label: "GPS accuracy"
                )
            }
        }
    }
}

private struct CompassDial: View {
    let heading: Double
    let targetBearing: Double?

    var body: some View {
        GeometryReader { proxy in
            let size = min(proxy.size.width, proxy.size.height)
            let radius = size / 2
            ZStack {
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [SurvTheme.elevated, SurvTheme.surface],
                            center: .center,
                            startRadius: 0,
                            endRadius: radius
                        )
                    )
                Circle()
                    .stroke(.white.opacity(0.12), lineWidth: 1)

                ZStack {
                    ForEach(0..<72, id: \.self) { index in
                        Capsule()
                            .fill(index % 6 == 0 ? Color.white : Color.white.opacity(0.45))
                            .frame(width: index % 6 == 0 ? 3 : 1.5, height: index % 6 == 0 ? 16 : 8)
                            .offset(y: -radius + 24)
                            .rotationEffect(.degrees(Double(index) * 5))
                    }

                    cardinal("N", angle: 0, radius: radius, color: SurvTheme.accent)
                    cardinal("E", angle: 90, radius: radius)
                    cardinal("S", angle: 180, radius: radius)
                    cardinal("W", angle: 270, radius: radius)

                    if let targetBearing {
                        Image(systemName: "mappin.circle.fill")
                            .font(.title2)
                            .foregroundStyle(SurvTheme.accent)
                            .offset(y: -radius + 54)
                            .rotationEffect(.degrees(targetBearing))
                            .accessibilityLabel("Active beacon bearing")
                    }
                }
                .rotationEffect(.degrees(-heading))
                .animation(.easeOut(duration: 0.18), value: heading)

                VStack(spacing: -4) {
                    Image(systemName: "location.north.fill")
                        .font(.system(size: size * 0.22, weight: .bold))
                        .foregroundStyle(SurvTheme.sky)
                    Circle()
                        .fill(SurvTheme.sky)
                        .frame(width: 14, height: 14)
                }
                .shadow(color: .black.opacity(0.35), radius: 8, y: 4)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Compass heading \(Int(heading.rounded())) degrees \(OutdoorMath.cardinalDirection(for: heading))")
    }

    private func cardinal(_ text: String, angle: Double, radius: Double, color: Color = .white) -> some View {
        Text(text)
            .font(.title2.bold())
            .foregroundStyle(color)
            .offset(y: -radius + 52)
            .rotationEffect(.degrees(angle))
    }
}
