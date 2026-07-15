import CoreLocation
import XCTest
@testable import Surv

final class OutdoorMathTests: XCTestCase {
    func testCardinalDirectionsWrap() {
        XCTAssertEqual(OutdoorMath.cardinalDirection(for: 0), "N")
        XCTAssertEqual(OutdoorMath.cardinalDirection(for: 90), "E")
        XCTAssertEqual(OutdoorMath.cardinalDirection(for: 225), "SW")
        XCTAssertEqual(OutdoorMath.cardinalDirection(for: 360), "N")
        XCTAssertEqual(OutdoorMath.cardinalDirection(for: -90), "W")
    }

    func testBearingDueEast() {
        let start = CLLocationCoordinate2D(latitude: 0, longitude: 0)
        let end = CLLocationCoordinate2D(latitude: 0, longitude: 1)
        XCTAssertEqual(OutdoorMath.bearing(from: start, to: end), 90, accuracy: 0.001)
    }

    func testPressureTrendFalls() {
        let now = Date()
        let samples = [
            PressureSample(date: now.addingTimeInterval(-3 * 3600), hectopascals: 1014),
            PressureSample(date: now, hectopascals: 1011)
        ]
        XCTAssertEqual(OutdoorMath.pressureTrend(samples: samples), .falling(-3))
    }
}
