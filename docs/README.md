# Surv documentation

This folder is the complete engineering and product handoff for Surv. Start with the Mac setup guide, then use the architecture and feature sections as the source of truth while testing or extending the app.

Surv is a native SwiftUI iOS/iPadOS application inspired by Trail Sense. It is intentionally offline-first, sensor-driven, dependency-free, and local-only. The current deployment target is iOS 17.0, the project records Xcode 16 as its creation tool version, and the checked-in shared scheme is named `Surv`.

## Recommended reading order on the Mac mini

1. [Prepare the Mac mini](getting-started/mac-mini-setup.md)
2. [Build and run](getting-started/build-and-run.md)
3. [Configure signing and a physical device](getting-started/signing-and-device.md)
4. [Understand the architecture](architecture/overview.md)
5. [Run automated tests](testing/automated-tests.md)
6. [Run the physical-device test plan](testing/manual-device-test-plan.md)
7. [Review release readiness](release/readiness-checklist.md)

## Documentation map

### Getting started

- [Mac mini setup](getting-started/mac-mini-setup.md): Xcode installation, first-launch setup, cloning, and tool verification
- [Build and run](getting-started/build-and-run.md): Xcode UI and `xcodebuild` workflows
- [Signing and device setup](getting-started/signing-and-device.md): bundle identifiers, teams, certificates, and iPhone trust

### Architecture

- [Architecture overview](architecture/overview.md): layers, ownership, dependencies, and system boundaries
- [Project structure](architecture/project-structure.md): every source directory and target
- [Lifecycle and data flow](architecture/lifecycle-and-data-flow.md): launch, sensors, persistence, and UI updates
- [Persistence](architecture/persistence.md): keys, retention, encoding, failure behavior, and migration concerns
- [Sensors and services](architecture/sensors-and-services.md): Core Location, Core Motion, pedometer, barometer, and torch
- [ADR 0001: Native SwiftUI](architecture/decisions/0001-native-swiftui.md)
- [ADR 0002: Offline local storage](architecture/decisions/0002-offline-local-storage.md)

### Features

- [Navigation and beacons](features/navigation-and-beacons.md)
- [Weather and astronomy](features/weather-and-astronomy.md)
- [Field tools](features/field-tools.md)
- [Onboarding, navigation shell, and design system](features/onboarding-and-design.md)

### Reference

- [Data models and state](reference/data-models-and-state.md)
- [Algorithms and constants](reference/algorithms-and-constants.md)
- [Permissions and privacy](reference/permissions-and-privacy.md)
- [Trail Sense reference map](reference/trail-sense-reference-map.md)

### Testing and release

- [Automated tests](testing/automated-tests.md)
- [Manual device test plan](testing/manual-device-test-plan.md)
- [Mac/iPhone validation report template](testing/mac-validation-report-template.md)
- [Troubleshooting](testing/troubleshooting.md)
- [Release readiness checklist](release/readiness-checklist.md)
- [Known limitations and roadmap](release/known-limitations-and-roadmap.md)

### Development

- [Development workflow](development/workflow.md)
- [Adding a feature](development/adding-a-feature.md)

## Current project facts

| Item | Current value |
| --- | --- |
| Product name | Surv |
| App target | `Surv` |
| Test target | `SurvTests` |
| Shared scheme | `Surv` |
| Deployment target | iOS 17.0 |
| Swift language setting | Swift 5.0 mode |
| Supported device families | iPhone and iPad |
| Placeholder app bundle ID | `com.example.Surv` |
| Placeholder test bundle ID | `com.example.SurvTests` |
| Third-party package dependencies | None |
| Network code | None |
| Persistence | Codable values in `UserDefaults` |
| Main Apple frameworks | SwiftUI, Combine, Core Location, Core Motion, AVFoundation, Charts, Foundation |

## Safety boundary

Surv is a decision aid, not certified navigation, medical, meteorological, water-treatment, or rescue equipment. A phone can lose power, sensor accuracy, GPS reception, or physical integrity. Field testing must always use independent navigation and safety equipment.
