import CoreLocation
import Foundation

struct SolarDay {
    let sunrise: Date?
    let solarNoon: Date?
    let sunset: Date?
}

struct MoonPhase {
    let fraction: Double
    let name: String

    var illumination: Double {
        0.5 * (1 - cos(2 * .pi * fraction))
    }

    var symbol: String {
        switch fraction {
        case 0..<0.0625, 0.9375...1: return "moonphase.new.moon"
        case 0.0625..<0.1875: return "moonphase.waxing.crescent"
        case 0.1875..<0.3125: return "moonphase.first.quarter"
        case 0.3125..<0.4375: return "moonphase.waxing.gibbous"
        case 0.4375..<0.5625: return "moonphase.full.moon"
        case 0.5625..<0.6875: return "moonphase.waning.gibbous"
        case 0.6875..<0.8125: return "moonphase.last.quarter"
        default: return "moonphase.waning.crescent"
        }
    }
}

enum AstronomyCalculator {
    static func solarDay(for date: Date, coordinate: CLLocationCoordinate2D, calendar: Calendar = .current) -> SolarDay {
        let sunrise = solarEvent(for: date, coordinate: coordinate, sunrise: true, calendar: calendar)
        let sunset = solarEvent(for: date, coordinate: coordinate, sunrise: false, calendar: calendar)
        let noon: Date?
        if let sunrise, let sunset {
            noon = sunrise.addingTimeInterval(sunset.timeIntervalSince(sunrise) / 2)
        } else {
            noon = nil
        }
        return SolarDay(sunrise: sunrise, solarNoon: noon, sunset: sunset)
    }

    static func moonPhase(on date: Date) -> MoonPhase {
        let reference = Date(timeIntervalSince1970: 947_182_440) // New moon: 2000-01-06 18:14 UTC
        let lunarMonth = 29.53058867 * 86_400
        let elapsed = date.timeIntervalSince(reference)
        let fraction = ((elapsed.truncatingRemainder(dividingBy: lunarMonth)) + lunarMonth)
            .truncatingRemainder(dividingBy: lunarMonth) / lunarMonth

        let name: String
        switch fraction {
        case 0..<0.0625, 0.9375...1: name = "New moon"
        case 0.0625..<0.1875: name = "Waxing crescent"
        case 0.1875..<0.3125: name = "First quarter"
        case 0.3125..<0.4375: name = "Waxing gibbous"
        case 0.4375..<0.5625: name = "Full moon"
        case 0.5625..<0.6875: name = "Waning gibbous"
        case 0.6875..<0.8125: name = "Last quarter"
        default: name = "Waning crescent"
        }
        return MoonPhase(fraction: fraction, name: name)
    }

    private static func solarEvent(
        for date: Date,
        coordinate: CLLocationCoordinate2D,
        sunrise: Bool,
        calendar: Calendar
    ) -> Date? {
        let day = Double(calendar.ordinality(of: .day, in: .year, for: date) ?? 1)
        let longitudeHour = coordinate.longitude / 15
        let approximateTime = day + ((sunrise ? 6 : 18) - longitudeHour) / 24
        let meanAnomaly = 0.9856 * approximateTime - 3.289
        var trueLongitude = meanAnomaly
            + 1.916 * sin(meanAnomaly.radians)
            + 0.020 * sin((2 * meanAnomaly).radians)
            + 282.634
        trueLongitude = normalized(trueLongitude)

        var rightAscension = atan(0.91764 * tan(trueLongitude.radians)).degrees
        rightAscension = normalized(rightAscension)
        let longitudeQuadrant = floor(trueLongitude / 90) * 90
        let ascensionQuadrant = floor(rightAscension / 90) * 90
        rightAscension = (rightAscension + longitudeQuadrant - ascensionQuadrant) / 15

        let sinDeclination = 0.39782 * sin(trueLongitude.radians)
        let cosDeclination = cos(asin(sinDeclination))
        let cosHourAngle = (
            cos(90.833.radians) - sinDeclination * sin(coordinate.latitude.radians)
        ) / (cosDeclination * cos(coordinate.latitude.radians))

        guard (-1...1).contains(cosHourAngle) else { return nil }
        var hourAngle = acos(cosHourAngle).degrees
        if sunrise { hourAngle = 360 - hourAngle }
        hourAngle /= 15

        let localMeanTime = hourAngle + rightAscension - 0.06571 * approximateTime - 6.622
        let rawUniversalTime = localMeanTime - longitudeHour
        let dayOffset = floor(rawUniversalTime / 24)
        let universalTime = normalizedHours(rawUniversalTime)

        var utcCalendar = Calendar(identifier: .gregorian)
        utcCalendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let localDateComponents = calendar.dateComponents([.year, .month, .day], from: date)
        guard let start = utcCalendar.date(from: localDateComponents) else {
            return nil
        }
        return start.addingTimeInterval((dayOffset * 24 + universalTime) * 3600)
    }

    private static func normalized(_ degrees: Double) -> Double {
        let value = degrees.truncatingRemainder(dividingBy: 360)
        return value < 0 ? value + 360 : value
    }

    private static func normalizedHours(_ hours: Double) -> Double {
        let value = hours.truncatingRemainder(dividingBy: 24)
        return value < 0 ? value + 24 : value
    }
}

private extension Double {
    var radians: Double { self * .pi / 180 }
    var degrees: Double { self * 180 / .pi }
}
