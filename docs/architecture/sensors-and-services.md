# Sensors and services

## SensorService ownership

`SensorService` owns one instance of each hardware manager for the process lifetime:

- `CLLocationManager`
- `CMMotionManager`
- `CMAltimeter`
- `CMPedometer`

It publishes normalized values for SwiftUI rather than exposing the manager objects.

## Location configuration

| Setting | Value |
| --- | --- |
| Accuracy | `kCLLocationAccuracyBest` |
| Distance filter | 1 meter |
| Requested authorization | When In Use |
| Heading filter | 1 degree |
| Background updates | Not enabled |

When authorization is undetermined, starting the service requests When In Use access. Authorized states begin both location and heading updates. Denied or restricted states do not start location updates.

Published location fields used by the app include coordinate, altitude, speed, and horizontal accuracy. A negative speed is clamped to zero by the compass UI.

## Heading selection

Core Location may report both true and magnetic headings. Surv selects:

1. `trueHeading` when it is non-negative
2. otherwise `magneticHeading`

The UI also stores heading accuracy, although it currently does not render that number. The delegate permits the system heading-calibration UI.

Current limitation: `headingOrientation` is not adjusted when the interface rotates. Portrait behavior is the primary tested orientation even though the plist permits landscape.

## Device motion

Device-motion updates run at 20 Hz on the main operation queue when available. Surv retains roll and pitch in radians and converts them to degrees in `LevelView`.

The bubble UI maps ±45° to its maximum visual offset and clamps larger angles to the edge. “Level” means absolute pitch and roll are each below 1°.

## Barometer and relative altitude

The altimeter starts only when `CMAltimeter.isRelativeAltitudeAvailable()` returns true.

`CMAltitudeData.pressure` is supplied in kilopascals. Surv multiplies by 10 to display and store hectopascals:

```text
hPa = kPa × 10
```

Relative altitude is measured from the moment updates begin. It is not absolute elevation and resets with the service/app session.

## Pedometer

Step updates begin only when `CMPedometer.isStepCountingAvailable()` is true. The query/update start date is local midnight for the current day. Surv publishes the cumulative `numberOfSteps`.

The current implementation does not restart the query automatically across midnight while the process remains alive. Include this in long-duration testing and correct it before relying on uninterrupted multi-day sessions.

## TorchService

`TorchService` obtains the default video capture device and checks `hasTorch`. To change state it:

1. locks the capture device for configuration
2. enables the torch at the lower of 0.7 and the device maximum, or sets mode to off
3. unlocks the device
4. updates published availability and on/off state

Configuration errors mark the torch unavailable and off. `FlashlightView` explicitly turns the torch off when leaving the screen.

## Simulator expectations

The Simulator is useful for layout, navigation, persistence, unit tests, and manually injected location. It is not a substitute for physical-device verification:

| Capability | Simulator expectation |
| --- | --- |
| GPS coordinate | Simulated routes/locations supported |
| Heading | Limited or unavailable |
| Barometer | Unavailable |
| Relative altitude | Unavailable |
| Device motion level | Unavailable or not representative |
| Pedometer | Unavailable |
| Torch | Unavailable |

## Future service improvements

- lifecycle-aware stop/restart methods
- dependency protocols and test doubles
- heading-orientation handling
- midnight pedometer rollover
- explicit sensor availability model
- app-scene active/inactive handling
- battery-aware update profiles
- structured errors instead of Boolean availability
