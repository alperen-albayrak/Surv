# Data models and state

## Beacon

`Beacon` conforms to `Codable`, `Identifiable`, and `Hashable`.

| Property | Type | Mutability | Notes |
| --- | --- | --- | --- |
| `id` | `UUID` | immutable | stable identity |
| `name` | `String` | mutable | UI requires nonblank on creation |
| `latitude` | `Double` | mutable | UI validates -90 through 90 |
| `longitude` | `Double` | mutable | UI validates -180 through 180 |
| `elevation` | `Double?` | mutable | meters from `CLLocation` when prefilled |
| `note` | `String` | mutable | defaults to empty |
| `kind` | `Beacon.Kind` | mutable | seven Codable raw-string cases |
| `createdAt` | `Date` | immutable | creation timestamp |

The computed `coordinate` constructs `CLLocationCoordinate2D` and is not encoded separately.

## PressureSample

`PressureSample` conforms to `Codable`, `Identifiable`, and `Hashable`.

| Property | Type | Notes |
| --- | --- | --- |
| `id` | `UUID` | stable chart/list identity |
| `date` | `Date` | wall-clock observation time |
| `hectopascals` | `Double` | pressure after kPa-to-hPa conversion |

## PackingItem

`PackingItem` conforms to `Codable`, `Identifiable`, and `Hashable`.

| Property | Type | Notes |
| --- | --- | --- |
| `id` | `UUID` | stable list identity |
| `name` | `String` | user text |
| `isPacked` | `Bool` | checklist state |

## PressureTrend

An `Equatable` result enum:

```swift
case rising(Double)
case steady(Double)
case falling(Double)
case unknown
```

The associated value is the signed hPa change over the selected comparison interval. Computed properties provide user-facing title, detail, and SF Symbol.

## SolarDay

Stores optional `Date` values for sunrise, midpoint solar noon, and sunset. All are optional so polar-day/night calculations can safely return no horizon crossing.

## MoonPhase

Stores:

- `fraction` in the synodic cycle
- human-readable phase name
- computed illuminated fraction
- computed SF Symbol name

## AppStore state ownership

| Published property | Persistent | Consumers |
| --- | --- | --- |
| `beacons` | Yes | Beacons and Compass |
| `pressureHistory` | Yes | Weather |
| `packingItems` | Yes | Packing List |
| `activeBeaconID` | Yes | Beacons and Compass |
| `hasSeenWelcome` | Yes | Root onboarding presentation |

`activeBeacon` is computed and not separately stored.

## SensorService state ownership

All properties are published read-only outside the service:

| Property | Type | Persistence |
| --- | --- | --- |
| `authorizationStatus` | `CLAuthorizationStatus` | None |
| `location` | `CLLocation?` | None |
| `heading` | `Double` | None |
| `headingAccuracy` | `Double` | None |
| `pressure` | `Double?` hPa | Samples copied to AppStore |
| `relativeAltitude` | `Double?` meters | None |
| `roll` | `Double` radians | None |
| `pitch` | `Double` radians | None |
| `stepsToday` | `Int?` | None |

## TorchService state ownership

- `isOn`: app's last successfully applied torch state
- `isAvailable`: whether the last capability/configuration check succeeded

These are transient and reset on launch.

## View-local state

Examples that intentionally do not enter the global store:

- selected root tab
- astronomy selected date
- add-beacon form fields
- flashlight SOS task/running flag
- lightning flash and measured timestamps
- water timer start time
- converter category and input
- packing-list new-item draft

This state is lost when the relevant view is destroyed or the app terminates.
