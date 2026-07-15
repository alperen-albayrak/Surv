# Build and run

## Xcode workflow

1. Open `Surv.xcodeproj`.
2. Choose the shared `Surv` scheme.
3. Choose a destination.
4. Press Command-B to build.
5. Press Command-R to run.
6. Press Command-U to run unit tests.

For Simulator, use a modern iPhone destination first. Then verify at least one iPad because the target includes both device families.

## Command-line discovery

Never hard-code a simulator name until checking what this Xcode installation provides:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -showdestinations
```

## Build for a generic Simulator

This verifies compilation without signing or choosing a specific booted device:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -configuration Debug \
  -destination 'generic/platform=iOS Simulator' \
  -derivedDataPath .build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  build
```

## Build for a named Simulator

Replace the example name and OS with a destination shown by `-showdestinations`:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -configuration Debug \
  -destination 'platform=iOS Simulator,name=<simulator-name>,OS=<runtime-version>' \
  -derivedDataPath .build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  build
```

Using a destination ID avoids ambiguity when duplicate names exist:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -destination 'id=<simulator-udid>' \
  -derivedDataPath .build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  build
```

## Run unit tests

Tests require a concrete Simulator destination:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -configuration Debug \
  -destination 'platform=iOS Simulator,name=<simulator-name>,OS=<runtime-version>' \
  -derivedDataPath .build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  test
```

See [Automated tests](../testing/automated-tests.md) for focused testing and expected cases.

## Build the Release configuration

Run this before archiving to catch optimization-only issues:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -configuration Release \
  -destination 'generic/platform=iOS Simulator' \
  -derivedDataPath .build/DerivedData-Release \
  CODE_SIGNING_ALLOWED=NO \
  build
```

## Run on a physical iPhone

1. Configure signing.
2. Connect the iPhone by USB for the first setup.
3. Unlock it and accept trust prompts.
4. Enable Developer Mode on the device if requested by iOS.
5. Select the iPhone as the destination.
6. Press Command-R.
7. Respond to location/motion permission prompts intentionally according to the test case.

Hardware behavior is documented in [Sensors and services](../architecture/sensors-and-services.md).

## Build outputs

With the documented commands, outputs are isolated under `.build/`. This path is ignored by Git. Xcode's default UI builds otherwise use its global Derived Data location.

## Warnings expected before release cleanup

- The AppIcon catalog does not yet reference final 1024×1024 artwork.
- The bundle identifier is a placeholder until changed for your team.
- Signing is unconfigured in the checked-in project by design.

Swift compiler errors, missing source membership, malformed asset catalogs, or missing permission strings are not expected and should be fixed rather than ignored.

## Useful diagnostics

Show resolved build settings:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -configuration Debug \
  -showBuildSettings
```

Show installed SDKs:

```bash
xcodebuild -showsdks
```

Show booted Simulator state:

```bash
xcrun simctl list devices booted
```
