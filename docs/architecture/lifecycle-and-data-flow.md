# Lifecycle and data flow

## Launch sequence

1. iOS starts `SurvApp` through its `@main` declaration.
2. SwiftUI creates `AppStore`, `SensorService`, and `TorchService` as `StateObject` instances.
3. `RootView` receives those instances through the environment.
4. The root view is forced into dark appearance with `preferredColorScheme(.dark)`.
5. The root `.task` calls `SensorService.start()` once for the service lifetime.
6. If `hasSeenWelcome` is false, the non-dismissible welcome sheet is presented.
7. Sensor publishers update the UI as readings arrive.
8. Non-nil pressure readings are passed from `SurvApp` to `AppStore.recordPressure`.

`SensorService.start()` is guarded by `hasStarted`, so repeated SwiftUI task evaluation does not start duplicate location, motion, altimeter, or pedometer streams.

## Root navigation

`RootView` maintains transient `selection: AppTab` state. The five tabs are:

| Tab | Root view | Primary state |
| --- | --- | --- |
| Navigate | `CompassView` | sensor readings and active beacon |
| Weather | `WeatherView` | pressure history and live pressure |
| Sky | `AstronomyView` | location and selected date |
| Beacons | `BeaconsView` | saved beacons and current location |
| Tools | `ToolsView` | service- or store-specific state |

Each tab embeds its own `NavigationStack`.

When the user taps Navigate on a beacon:

1. `BeaconsView` assigns the beacon ID to `AppStore.activeBeaconID`.
2. That UUID is persisted immediately.
3. The callback passed by `RootView` changes the selected tab to Navigate.
4. `CompassView` resolves `AppStore.activeBeacon` from the ID.
5. The current sensor coordinate and beacon coordinate feed distance and bearing calculations.
6. The compass marker updates as the device heading changes.

## Sensor update paths

### Location

```text
CLLocationManager delegate
  -> latest valid CLLocation
  -> main-actor SensorService.location
  -> @Published notification
  -> Compass, Beacons, Astronomy, Water Timer
```

A location is accepted only when it exists and reports a non-negative horizontal accuracy.

### Heading

```text
CLHeading delegate
  -> trueHeading when valid, otherwise magneticHeading
  -> SensorService.heading and headingAccuracy
  -> rotating CompassDial and heading summary
```

### Motion

```text
CMMotionManager deviceMotion at 20 Hz
  -> attitude.roll / attitude.pitch in radians
  -> SensorService
  -> Bubble Level position and degree labels
```

### Pressure

```text
CMAltimeter callback
  -> pressure kPa × 10 = hPa
  -> SensorService.pressure
  -> SurvApp onReceive
  -> AppStore.recordPressure
  -> no more than one sample per 15 minutes
  -> discard samples older than 48 hours
  -> Weather chart and trend
```

Relative altitude is kept only for the current service session and is not persisted.

### Steps

The pedometer starts at the current calendar day's start. `CMPedometer` provides the cumulative step count since that time. The value is transient and recalculated by the framework rather than stored by Surv.

## Persistence timing

Every published persisted property has a `didSet` observer. Mutating beacons, pressure samples, packing items, the active beacon ID, or the welcome flag writes that value immediately to `UserDefaults`.

This design has no explicit Save transaction. UI operations such as toggling a packing item or selecting a beacon become durable as soon as the bound array/property changes.

## Application termination and restart

On termination:

- hardware updates stop with the process
- live heading/location/pressure/motion/step properties disappear
- relative altitude resets
- the torch is controlled by the system if the process exits
- persisted arrays and preferences remain in the app container

On the next launch, `AppStore` decodes its stored values before the root UI appears, then sensors start producing fresh transient values.

## Background behavior

The current app does not request Always location permission, background modes, notification permission, or background tasks. Sensor monitoring is designed for foreground use. Do not assume the 15-minute pressure cadence continues while suspended or terminated.
