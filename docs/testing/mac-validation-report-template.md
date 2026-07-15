# Mac and iPhone validation report template

Copy this file for each release candidate, for example `validation-1.0.0-build-1.md`. Do not overwrite the template.

## Build identity

| Field | Value |
| --- | --- |
| Date | |
| Tester | |
| Git commit | |
| Branch/tag | |
| Marketing version | |
| Build number | |
| Configuration | Debug / Release |

## Mac environment

| Field | Value |
| --- | --- |
| Mac model | Mac mini M4 |
| Memory | 32 GB |
| macOS version/build | |
| Xcode version/build | |
| Active developer path | |
| iOS Simulator runtime | |
| Simulator device | |

Capture with:

```bash
sw_vers
xcodebuild -version
xcode-select --print-path
git rev-parse HEAD
xcodebuild -project Surv.xcodeproj -scheme Surv -showdestinations
```

## Physical device environment

| Field | Value |
| --- | --- |
| iPhone/iPad model | |
| iOS version/build | |
| Available sensors | compass / barometer / motion / pedometer / torch |
| Location mode | precise / approximate / denied |
| Motion permission | granted / denied |

## Automated results

| Check | Result | Evidence/notes |
| --- | --- | --- |
| `xcodebuild -list` | Pass / Fail | |
| Debug Simulator build | Pass / Fail | |
| Release Simulator build | Pass / Fail | |
| Unit tests | Pass / Fail | |
| Static analyzer | Pass / Fail | |
| Signed device build | Pass / Fail | |
| Release archive | Pass / Fail / N/A | |

## Unit-test summary

| Suite | Passed | Failed | Skipped | Duration |
| --- | ---: | ---: | ---: | ---: |
| OutdoorMathTests | | | | |
| AstronomyCalculatorTests | | | | |
| Total | | | | |

## Manual feature results

| Area | Result | Notes/issue IDs |
| --- | --- | --- |
| Fresh install/onboarding | Pass / Fail | |
| Permissions | Pass / Fail | |
| Compass/heading | Pass / Fail | |
| GPS metrics | Pass / Fail | |
| Beacons/navigation | Pass / Fail | |
| Pressure/weather | Pass / Fail | |
| Astronomy | Pass / Fail | |
| Flashlight/SOS | Pass / Fail | |
| Bubble level | Pass / Fail | |
| Lightning distance | Pass / Fail | |
| Water timer | Pass / Fail | |
| Packing list | Pass / Fail | |
| Pedometer | Pass / Fail | |
| Converter | Pass / Fail | |
| Persistence/lifecycle | Pass / Fail | |
| Accessibility/layout | Pass / Fail | |

## Performance and energy

| Scenario | Duration | Battery/energy observation | Thermal observation | Notes |
| --- | ---: | --- | --- | --- |
| Compass foreground | | | | |
| Bubble level foreground | | | | |
| Weather foreground | | | | |
| Repeated tab navigation | | | | |

## Failures

For each failure record:

### Issue title

- Severity:
- Reproduction rate:
- Preconditions/permission state:
- Steps:
- Expected:
- Actual:
- First relevant log/error:
- Screenshot/video/result bundle:
- Workaround:
- Issue link:

## Release recommendation

- [ ] Approved for the intended next stage
- [ ] Approved with documented accepted risks
- [ ] Not approved

### Accepted risks

### Blocking issues

### Sign-off

| Role | Name | Date | Decision |
| --- | --- | --- | --- |
| Engineering | | | |
| Product/safety review | | | |
