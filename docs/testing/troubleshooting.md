# Troubleshooting

## Xcode cannot open or parse the project

- Confirm `Surv.xcodeproj/project.pbxproj` exists.
- Confirm the clone completed and Git LFS is not expected for this repository.
- Run `git status` and compare the project file with the repository version.
- Avoid hand-merging PBX conflicts without understanding object references.
- Try `xcodebuild -project Surv.xcodeproj -list` for a concise parser error.

## Scheme is missing

The shared scheme should exist at:

```text
Surv.xcodeproj/xcshareddata/xcschemes/Surv.xcscheme
```

In Xcode, use Product > Scheme > Manage Schemes and ensure Surv is visible/shared.

## No Simulator destination

```bash
xcodebuild -showsdks
xcrun simctl list devices available
```

Install an iOS runtime from Xcode Settings. Make sure `xcode-select` points at the intended full Xcode, not only Command Line Tools.

## Signing errors

See [Signing and device setup](../getting-started/signing-and-device.md). The most common causes are the placeholder bundle identifier, no selected team, an expired account session/certificate, or an untrusted device.

## AppIcon warning

The catalog currently defines a universal 1024×1024 slot without an assigned image filename. Add final opaque square artwork through Xcode before archiving/distribution. Do not reuse Trail Sense branding as final Surv artwork.

## Location never appears

- Test on a physical device outdoors.
- Check Settings > Privacy & Security > Location Services > Surv.
- Confirm Location Services is globally enabled.
- For Simulator, use Features > Location and choose a location/route.
- Delete/reinstall to retest the initial prompt.
- Inspect `authorizationStatus` in the debugger.

## Heading is wrong

- Move away from magnets, computers, speakers, vehicles, and metal structures.
- Complete the system calibration gesture if prompted.
- Compare true versus magnetic references correctly.
- Test portrait first; landscape heading orientation is a documented limitation.
- Check location authorization because true heading may be unavailable without it.

## Pressure or relative altitude is blank

- Simulator does not provide a barometer.
- Not all Apple devices provide relative altitude.
- Confirm `CMAltimeter.isRelativeAltitudeAvailable()` on the device.
- Test on a supported physical iPhone.
- Remember stored pressure appears only after a reading, and additional stored points are limited to one per 15 minutes.

## Steps are blank

- Simulator does not provide normal pedometer behavior.
- Check Motion & Fitness privacy settings.
- Confirm `CMPedometer.isStepCountingAvailable()`.
- Walk with the physical device and allow time for updates.

## Torch is unavailable

- Use a physical iPhone with a torch.
- Confirm no other camera session is holding the hardware.
- Test after locking/unlocking or relaunching.
- Inspect the thrown configuration error in a debugger if availability changes false.
- Simulator has no physical torch.

## Weather says “Learning”

This is expected until enough persisted pressure history exists. The comparison needs readings separated by more than 30 minutes and is intended to approximate a three-hour tendency.

## Astronomy times look shifted

- Verify location.
- Verify selected date.
- Verify device time zone matches the coordinate's intended civil time.
- Compare using identical coordinates and zenith assumptions.
- Remember the implementation is an approximation.

## Unit tests cannot load Surv

- Build the app target first.
- Confirm SurvTests has a target dependency on Surv.
- Confirm `TEST_HOST` and `BUNDLE_LOADER` resolve in `-showBuildSettings`.
- Use an iOS Simulator destination, not macOS.

## Stale or inexplicable build errors

First inspect the error and project changes. If it is clearly stale Derived Data, use Xcode Settings > Locations to open Derived Data and remove only Surv's derived output, or change the command's `-derivedDataPath` to a new directory. Avoid treating cache deletion as a substitute for diagnosing reproducible compiler errors.

## Capture useful bug information

Include:

- commit hash from `git rev-parse HEAD`
- Xcode version from `xcodebuild -version`
- macOS and iOS versions
- device/simulator model
- Debug or Release configuration
- exact destination
- permission state
- full first compiler/runtime error, not only the final summary
- reproduction steps and whether clean install changes behavior
