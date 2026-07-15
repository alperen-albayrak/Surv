# Permissions and privacy

## Permission inventory

Surv declares three usage descriptions in `Info.plist`.

| Key | Why it exists | Features affected when unavailable |
| --- | --- | --- |
| `NSLocationWhenInUseUsageDescription` | position, beacons, altitude, astronomy | coordinates, distance/bearing, current-location beacon, solar times, altitude-selected water timer |
| `NSMotionUsageDescription` | motion/fitness sensors | level, pressure/relative altitude, pedometer depending on system enforcement |
| `NSCameraUsageDescription` | camera hardware used for torch access | flashlight and SOS |

The app requests only When In Use location. It does not declare Always/background location behavior.

## Data inventory

### Persisted by Surv

- beacon coordinates, names, kinds, notes, optional elevation, and creation timestamps
- barometric pressure observations and timestamps for up to 48 hours
- packing-list text and checked state
- active beacon UUID
- welcome-screen completion flag

### Transient in memory

- current `CLLocation`, including coordinate, altitude, speed, and accuracy
- heading and heading accuracy
- roll and pitch
- current pressure and relative altitude
- current step count
- active tool timers and converter input
- torch state

### Not collected by the current implementation

- accounts or identity profiles
- contacts, photos, microphone audio, or health records
- advertising identifiers
- analytics or crash telemetry
- online map requests
- IP addresses or server logs operated by Surv

## Network boundary

Application Swift sources import no network or web framework and construct no remote URLs. The app has no application server. Trail Sense links appear only in repository documentation/credits, not in runtime network behavior.

## Local-only wording

Surv's privacy claim should be understood precisely:

- Surv itself does not upload or synchronize user data.
- Data resides in the iOS app sandbox.
- The operating system may include app-container data in device backup according to platform/user settings.
- A person with access to an unlocked device or its backups may be able to access application data.
- `UserDefaults` is not encryption designed for secret data.

Do not store highly sensitive free-form notes without first defining an appropriate protected-storage design.

## Permission testing matrix

Test each relevant state:

- not determined
- granted precisely
- granted with approximate location
- denied
- restricted, where available
- changed in Settings while the app is suspended
- device Location Services disabled globally
- Motion & Fitness access disabled
- camera/torch unavailable or in use by another process

## Permission UX limitations

- The compass denied-state explanation does not currently deep-link to Settings.
- Approximate-location mode is not explicitly explained.
- Motion authorization state is not surfaced separately.
- Torch errors are reduced to an unavailable Boolean.
- There is no permissions overview screen.

## Release privacy review

Before distribution:

1. Confirm runtime behavior still matches all usage-description text.
2. Inspect the built app for unexpected third-party frameworks.
3. Review current App Store privacy-label and privacy-manifest requirements in Apple's distribution documentation.
4. Declare only data types actually collected by the shipped build.
5. Repeat the review whenever adding an SDK, export feature, cloud sync, crash reporting, map provider, or network request.
