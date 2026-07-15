# Surv for iOS

Surv is a native SwiftUI field-tool app inspired directly by [Trail Sense](https://github.com/kylecorry31/Trail-Sense). It keeps the same guiding ideas—offline use, on-device sensor data, practical trail features, and no account—while using Apple frameworks and iOS interaction patterns.

## Included in this foundation

- Live compass, GPS coordinates, altitude, speed, accuracy, and step count
- Locally stored beacons with distance and return bearing
- Barometric pressure history and three-hour tendency
- Offline sunrise, sunset, daylight, and moon-phase calculations
- Flashlight with SOS, bubble level, lightning distance, and water-boil timer
- Packing list, pedometer estimate, and field unit conversion
- Dark, high-contrast SwiftUI interface modeled after Trail Sense's information hierarchy

All user data is stored on-device with `UserDefaults`-backed Codable models. The app has no networking entitlement and includes no networking code or third-party dependencies.

## Requirements

- Xcode 16 or later
- iOS 17 or later
- A physical iPhone is recommended because heading, barometer, pedometer, location, and torch behavior are limited in Simulator

Open `Surv.xcodeproj`, select your development team for the Surv target, and run on an iPhone. Change the placeholder bundle identifier (`com.example.Surv`) before distribution.

## Documentation

The complete Mac setup, build, architecture, feature, testing, troubleshooting, and release handoff begins at [`docs/README.md`](docs/README.md).

## Reference and licensing

This repository does not copy Trail Sense's Android implementation or survival-guide content. Product goals and interaction patterns are referenced from the local Trail Sense checkout. Trail Sense's MIT notice is retained in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
