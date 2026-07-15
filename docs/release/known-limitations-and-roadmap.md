# Known limitations and roadmap

This document distinguishes implemented behavior from likely next work. It prevents feature assumptions during testing and product planning.

## Platform and build

- Final app-icon artwork is missing.
- Bundle IDs and development team are placeholders/unset.
- The project targets iOS 17 and both iPhone/iPad, but the UI has not yet been physically validated across that full matrix.
- A macOS/Xcode build has not yet been run in the original Linux implementation environment.
- The explicit plist version values can drift from Xcode build settings.

## Architecture

- Services are concrete environment objects rather than protocol-based dependencies.
- Hardware callbacks have limited structured error reporting.
- No dedicated logging subsystem exists.
- Swift 6 strict concurrency has not been enabled/audited.
- There are no UI-test or snapshot-test targets.
- Persistence has no schema version or migration layer.

## Lifecycle and power

- Sensor managers start once and do not explicitly stop on scene inactivity.
- No foreground/background scene-phase policy exists.
- No background tracking, pressure monitoring, timer service, or notification delivery exists.
- The pedometer start date does not automatically roll over at midnight in a long-running process.
- High-frequency motion updates are fixed at 20 Hz without a power mode.

## Navigation

- No map, offline tile, photo map, or terrain layer.
- No recorded paths, GPX, backtrack, or route following.
- No waypoint groups, editing, search, sort, sharing, import, or export.
- No arrival radius/alert.
- No explicit declination display or compass calibration status.
- Landscape heading orientation needs correction/testing.
- Distance is straight-line only.

## Weather

- Tendency is based on uncompensated pressure.
- Elevation changes can dominate the trend.
- No sea-level calibration, temperature, humidity, cloud, precipitation, or online forecast.
- No background sample cadence.
- The trend may compare a sparse sample that is not exactly three hours old while still displaying `/ 3h`.

## Astronomy

- Compact approximate solar algorithm rather than a high-precision ephemeris.
- Solar noon is midpoint, not an independent transit calculation.
- Moon phase is approximate only.
- No moonrise/set, sun/moon azimuth/altitude, twilight, stars, events, eclipses, or terrain horizon.
- Civil-time display uses the device time zone, not a time zone derived from coordinate.

## Field tools

- SOS transmits once rather than looping.
- Water timer has no completion alert and falls back to one minute with missing location.
- Lightning distance ignores environmental speed-of-sound variation.
- Pedometer uses a fixed generic stride and has no history.
- Packing supports only one simple list.
- Converter supports only three one-way conversions.
- No flashlight brightness/mode control beyond fixed intensity and SOS.

## UX and accessibility

- Dark mode is forced; no light/system option.
- Onboarding cannot be reset in-app.
- No settings or diagnostics screen.
- Permission-denied UI does not open Settings.
- Full Dynamic Type, VoiceOver, Reduce Motion, contrast, iPad, and landscape audits remain.
- User-facing strings are not localized.

## Privacy and recovery

- UserDefaults is local but not a high-security secret store.
- No export, backup file, restore, or Surv-managed sync.
- OS device backups may include the application container.
- Deleting the app removes user-created state unless restored by platform backup behavior.

## Suggested phased roadmap

### Phase 0: Make the foundation releasable

- build/test on Mac and physical devices
- correct compiler/runtime issues found by Xcode
- final icon, identity, signing, versioning
- permission/accessibility/layout audit
- service lifecycle and midnight rollover
- more persistence/math tests
- release privacy and safety review

### Phase 1: Harden core navigation

- beacon edit/search/sort/share
- settings and units
- sensor status/accuracy UI
- compass orientation/calibration work
- GPX import/export foundations
- protocol-based sensor test doubles

### Phase 2: Offline paths and maps

- scalable structured persistence
- foreground path recording first
- explicit background-location product/privacy decision
- route statistics and backtrack
- user-imported offline map formats
- battery/performance policies

### Phase 3: Deeper field intelligence

- calibrated pressure monitoring
- expanded astronomy and twilight
- richer packing lists
- alerts/notifications with explicit permission UX
- additional Trail Sense-inspired tools selected by field value and validation confidence

Every roadmap phase must preserve offline usefulness and state clearly where a feature becomes unavailable without specific hardware or permission.
