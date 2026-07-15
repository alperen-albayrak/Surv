# Architecture overview

Surv uses a small, native SwiftUI architecture with observable application state and observable hardware services. Views render state and send user intent back to those objects. There is no server, networking client, database engine, analytics SDK, dependency-injection framework, or third-party package.

## System diagram

```mermaid
flowchart TD
    App[SurvApp] --> Root[RootView / TabView]
    App --> Store[AppStore]
    App --> Sensors[SensorService]
    App --> Torch[TorchService]

    Sensors --> CL[Core Location]
    Sensors --> CM[Core Motion]
    Sensors --> Altimeter[CMAltimeter]
    Sensors --> Pedometer[CMPedometer]
    Torch --> AV[AVFoundation torch]

    Root --> Compass[Compass UI]
    Root --> Weather[Weather UI]
    Root --> Sky[Astronomy UI]
    Root --> Beacons[Beacon UI]
    Root --> Tools[Field tools]

    Sensors --> Compass
    Sensors --> Weather
    Sensors --> Sky
    Sensors --> Beacons
    Sensors --> Tools
    Store --> Compass
    Store --> Weather
    Store --> Beacons
    Store --> Tools

    Store --> Defaults[(UserDefaults)]
    Sensors -->|pressure publisher| App
    App -->|15-minute sampling| Store
```

## Layer responsibilities

### App composition

`SurvApp` is the composition root. It creates one long-lived instance each of:

- `AppStore` for persisted domain state
- `SensorService` for position, heading, motion, pressure, altitude change, and steps
- `TorchService` for camera-torch state

The instances are installed into the SwiftUI environment with `environmentObject`. This keeps feature views free from global singletons while retaining one shared source of truth per process.

### Models and state

The model layer contains value types:

- `Beacon`
- `PressureSample`
- `PackingItem`
- supporting enums such as `Beacon.Kind` and `PressureTrend`

`AppStore` owns arrays of those models and the selected beacon/welcome state. Its published properties persist on mutation.

### Services

Services wrap Apple hardware frameworks:

- `SensorService` centralizes Core Location and Core Motion ownership.
- `TorchService` centralizes configuration locking and torch state.

Views never instantiate location managers, motion managers, altimeters, pedometers, or capture devices directly.

### Utilities

Pure or nearly pure calculation code is isolated from the UI:

- `OutdoorMath` handles headings, cardinal labels, bearings, distances, measurement formatting, and pressure tendency.
- `AstronomyCalculator` computes solar events and a synodic moon phase locally.

This is the most unit-testable part of the application.

### Views

Views are grouped by feature. Each tab owns a `NavigationStack`, allowing tools and detail pages to push independently without coupling navigation history between tabs.

## Dependency direction

The intended dependency direction is:

```text
Views -> AppStore / Services -> Apple frameworks
Views -> Models / Utilities
AppStore -> Models / Foundation persistence
Utilities -> Models / Foundation / Core Location value types
```

Models do not import or depend on feature views. Calculation utilities do not call services. Services do not know about specific screens.

## Concurrency model

`AppStore`, `SensorService`, and `TorchService` are annotated `@MainActor`. Published state changes therefore belong to the main actor, matching SwiftUI's rendering expectations.

Core Location delegate methods are declared `nonisolated` and forward values into `Task { @MainActor in ... }`. Core Motion, altimeter, and pedometer callbacks also forward state updates to the main actor. The project currently uses Swift 5 language mode, so a future Swift 6 migration should explicitly re-audit sendability and delegate isolation warnings.

## Architectural constraints

- Offline operation is a product requirement, not merely a current implementation detail.
- User location and trail-related data must remain on-device.
- Hardware may be absent or unavailable; feature UIs must degrade safely.
- Sensor readings are aids and require clear accuracy/limitation language.
- The app currently favors a small codebase over repository protocols or a formal dependency container.

## Deliberate non-goals in the current foundation

- Android code reuse or an Android runtime wrapper
- Cross-platform UI frameworks
- Online maps or remote weather data
- Background path tracking
- Cloud synchronization
- Accounts, analytics, advertising, or telemetry
- Full Trail Sense feature parity

See [Known limitations and roadmap](../release/known-limitations-and-roadmap.md) for the practical consequences.
