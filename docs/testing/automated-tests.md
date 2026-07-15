# Automated tests

## Current unit-test target

The `SurvTests` target is attached to the shared `Surv` scheme. It hosts two test files.

### OutdoorMathTests

Current coverage:

- `0° -> N`
- `90° -> E`
- `225° -> SW`
- `360° -> N`
- `-90° -> W`
- due-east initial bearing from `(0,0)` to `(0,1)` equals 90°
- a 3 hPa drop over three hours classifies as `.falling(-3)`

### AstronomyCalculatorTests

Current coverage:

- equinox daylight at the equator is approximately 12 hours, with ±0.25-hour tolerance
- approximate moon illumination always lies in `0...1`

## Run all tests in Xcode

- Product > Test
- or Command-U
- or use the Test navigator to run a target/class/method

## Run all tests from the command line

First choose a concrete destination shown by:

```bash
xcodebuild -project Surv.xcodeproj -scheme Surv -showdestinations
```

Then:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -destination 'platform=iOS Simulator,name=<simulator-name>,OS=<runtime-version>' \
  -derivedDataPath .build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  test
```

## Run a focused test

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -destination 'platform=iOS Simulator,name=<simulator-name>,OS=<runtime-version>' \
  -derivedDataPath .build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  -only-testing:SurvTests/OutdoorMathTests/testBearingDueEast \
  test
```

Class-level filtering:

```text
-only-testing:SurvTests/OutdoorMathTests
```

## Recommended next unit tests

### Outdoor math

- bearings across the antimeridian
- near-pole bearing behavior
- zero distance and coincident coordinates
- all cardinal boundary values at ±22.5°
- localized distance formatting separated from numeric tests
- pressure thresholds exactly at +1.5 and -1.5 hPa
- insufficient pressure interval
- sparse pressure target selection

### Astronomy

- sunrise/sunset ordering for multiple hemispheres
- UTC previous-day rollover in east Asia/Oceania
- next-day rollover cases
- polar day and polar night nil events
- leap-day day-of-year calculation
- known moon phase fixtures with realistic tolerance
- selected calendar/time-zone combinations

### Persistence

Construct `AppStore` with a dedicated test `UserDefaults` suite and cover:

- clean defaults
- Codable round trip for every beacon kind
- active-beacon clearing on deletion
- pressure 15-minute sampling boundary
- pressure 48-hour pruning
- corrupt-data fallback
- default packing-list creation

### Services and UI

The current concrete Apple managers make isolated tests difficult. Introduce protocols/test doubles before adding deterministic service tests. UI tests should cover onboarding, beacon creation/navigation, packing persistence, converter outputs, and denied permission states.

## Test isolation

Do not use `.standard` defaults in persistence unit tests because state can leak across cases. Use a unique suite name, clear its persistent domain in setup/teardown, and inject it through `AppStore(defaults:)`.

## Continuous integration outline

A macOS CI runner with the required Xcode/iOS runtime can execute the same `xcodebuild test` command. Pin the intended Xcode version in CI configuration, print `xcodebuild -version`, use a known Simulator destination, and preserve `.xcresult` artifacts on failure.
