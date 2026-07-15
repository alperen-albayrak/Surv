import CoreLocation
import Foundation

enum OutdoorMath {
    static func normalizedDegrees(_ degrees: Double) -> Double {
        let value = degrees.truncatingRemainder(dividingBy: 360)
        return value < 0 ? value + 360 : value
    }

    static func cardinalDirection(for degrees: Double) -> String {
        let directions = ["N", "NE", "E", "SE", "S", "SW", "W", "NW"]
        let index = Int((normalizedDegrees(degrees) + 22.5) / 45) % directions.count
        return directions[index]
    }

    static func bearing(from start: CLLocationCoordinate2D, to end: CLLocationCoordinate2D) -> Double {
        let lat1 = start.latitude.radians
        let lat2 = end.latitude.radians
        let deltaLongitude = (end.longitude - start.longitude).radians
        let y = sin(deltaLongitude) * cos(lat2)
        let x = cos(lat1) * sin(lat2) - sin(lat1) * cos(lat2) * cos(deltaLongitude)
        return normalizedDegrees(atan2(y, x).degrees)
    }

    static func distance(from start: CLLocationCoordinate2D, to end: CLLocationCoordinate2D) -> Double {
        CLLocation(latitude: start.latitude, longitude: start.longitude)
            .distance(from: CLLocation(latitude: end.latitude, longitude: end.longitude))
    }

    static func formatDistance(_ meters: Double) -> String {
        let measurement = Measurement(value: meters, unit: UnitLength.meters)
        return measurement.formatted(.measurement(width: .abbreviated, usage: .road))
    }

    static func formatAltitude(_ meters: Double) -> String {
        Measurement(value: meters, unit: UnitLength.meters)
            .formatted(.measurement(width: .abbreviated))
    }

    static func pressureTrend(samples: [PressureSample]) -> PressureTrend {
        guard let latest = samples.last else { return .unknown }
        let target = latest.date.addingTimeInterval(-3 * 60 * 60)
        guard let earlier = samples.min(by: {
            abs($0.date.timeIntervalSince(target)) < abs($1.date.timeIntervalSince(target))
        }), latest.date.timeIntervalSince(earlier.date) > 30 * 60 else {
            return .unknown
        }

        let change = latest.hectopascals - earlier.hectopascals
        if change > 1.5 { return .rising(change) }
        if change < -1.5 { return .falling(change) }
        return .steady(change)
    }
}

enum PressureTrend: Equatable {
    case rising(Double)
    case steady(Double)
    case falling(Double)
    case unknown

    var title: String {
        switch self {
        case .rising: return "Rising"
        case .steady: return "Steady"
        case .falling: return "Falling"
        case .unknown: return "Learning"
        }
    }

    var detail: String {
        switch self {
        case .rising(let change), .steady(let change), .falling(let change):
            return String(format: "%+.1f hPa / 3h", change)
        case .unknown:
            return "Needs about 3 hours of readings"
        }
    }

    var symbol: String {
        switch self {
        case .rising: return "arrow.up.right"
        case .steady: return "arrow.right"
        case .falling: return "arrow.down.right"
        case .unknown: return "ellipsis"
        }
    }
}

private extension Double {
    var radians: Double { self * .pi / 180 }
    var degrees: Double { self * 180 / .pi }
}
