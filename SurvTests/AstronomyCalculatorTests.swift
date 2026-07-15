import CoreLocation
import XCTest
@testable import Surv

final class AstronomyCalculatorTests: XCTestCase {
    func testEquinoxAtEquatorIsAboutTwelveHours() throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let date = try XCTUnwrap(calendar.date(from: DateComponents(year: 2026, month: 3, day: 20, hour: 12)))
        let day = AstronomyCalculator.solarDay(
            for: date,
            coordinate: CLLocationCoordinate2D(latitude: 0, longitude: 0),
            calendar: calendar
        )
        let sunrise = try XCTUnwrap(day.sunrise)
        let sunset = try XCTUnwrap(day.sunset)
        XCTAssertEqual(sunset.timeIntervalSince(sunrise) / 3600, 12, accuracy: 0.25)
    }

    func testMoonIlluminationStaysInRange() {
        let phase = AstronomyCalculator.moonPhase(on: Date())
        XCTAssertTrue((0...1).contains(phase.illumination))
    }
}
