# Project structure

The repository contains one application target and one unit-test target.

```text
Surv/
├── Surv.xcodeproj/
│   ├── project.pbxproj
│   └── xcshareddata/xcschemes/Surv.xcscheme
├── Surv/
│   ├── App/
│   ├── Models/
│   ├── Services/
│   ├── Utilities/
│   ├── Views/
│   │   ├── Astronomy/
│   │   ├── Beacons/
│   │   ├── Compass/
│   │   ├── Components/
│   │   ├── Tools/
│   │   └── Weather/
│   └── Resources/
│       └── Assets.xcassets/
├── SurvTests/
├── docs/
├── README.md
└── THIRD_PARTY_NOTICES.md
```

## Project metadata

### `Surv.xcodeproj/project.pbxproj`

Defines:

- the `Surv` application target
- the `SurvTests` unit-test bundle
- Debug and Release configurations
- iOS 17.0 deployment target
- iPhone and iPad device families
- the explicit `Info.plist`
- the asset-catalog resource phase
- all Swift compile-source memberships
- placeholder product bundle identifiers

The project does not reference Swift Package Manager dependencies, CocoaPods, Carthage, binary frameworks, or custom build scripts.

### `Surv.xcodeproj/xcshareddata/xcschemes/Surv.xcscheme`

The checked-in scheme builds `Surv`, runs `SurvTests`, launches the app, supports profiling and analysis, and creates Release archives. Because it is shared, it is available immediately after cloning and to command-line automation.

## Application source directories

### `App/`

- `SurvApp.swift`: application entry point and dependency composition
- `RootView.swift`: onboarding sheet, five-tab shell, and tab selection

### `Models/`

- `Beacon.swift`: beacons plus `PressureSample` and `PackingItem` value models
- `AppStore.swift`: published state, default packing list, Codable persistence, pressure sampling, and deletion behavior

### `Services/`

- `SensorService.swift`: Core Location, device motion, relative altitude, pressure, and step counting
- `TorchService.swift`: physical torch availability, configuration locking, and on/off state

### `Utilities/`

- `OutdoorMath.swift`: navigation, display measurements, and pressure-trend calculations
- `AstronomyCalculator.swift`: sunrise, solar noon, sunset, and moon-phase calculations

### `Views/Components/`

- `Theme.swift`: color tokens, `FieldCard`, metrics, headings, primary button style, sensor-unavailable state, and background modifier

### Feature view directories

- `Views/Compass/CompassView.swift`: heading summary, compass rose, target marker, active-beacon card, and live metrics
- `Views/Beacons/BeaconsView.swift`: empty state, list, navigation selection, deletion, and add-beacon form
- `Views/Weather/WeatherView.swift`: pressure trend, 48-hour chart, live details, and interpretation guidance
- `Views/Astronomy/AstronomyView.swift`: date selection, solar arc, daylight summary, and lunar phase
- `Views/Tools/ToolsView.swift`: tool grid and typed navigation links
- `Views/Tools/*.swift`: one file per field tool or about screen

### `Resources/`

- `Info.plist`: product metadata, location/motion/camera usage descriptions, launch-screen declaration, and orientations
- `Assets.xcassets/AccentColor.colorset`: orange accent color
- `Assets.xcassets/AppIcon.appiconset`: app-icon slot; final 1024×1024 artwork is not yet assigned

## Tests

- `OutdoorMathTests.swift`: cardinal wrapping, due-east bearing, and falling pressure tendency
- `AstronomyCalculatorTests.swift`: equinox daylight near the equator and moon illumination bounds

## Adding files

This project uses explicit `PBXFileReference` and `PBXBuildFile` entries rather than Xcode 16 synchronized folders. When adding a Swift file through Finder or the terminal, also add it to the correct target in Xcode's File Inspector. Creating the file from within the Xcode project navigator and checking the intended target is the safest workflow.
