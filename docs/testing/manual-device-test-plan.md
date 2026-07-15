# Manual physical-device test plan

Run this plan on at least one physical iPhone. Record device model, iOS version, Xcode version, build commit, orientation, permission state, expected result, actual result, and evidence for every failure.

Use [Mac and iPhone validation report template](mac-validation-report-template.md) to capture a repeatable release-candidate result.

## Pass prerequisites

- Debug build succeeds with no unexpected warnings.
- Release Simulator build succeeds.
- All unit tests pass.
- Unique development bundle identifier and signing team are configured.
- Independent compass/map/known measurements are available for comparisons.
- Testing takes place in a safe environment; do not conduct distracted field tests near roads, cliffs, water, storms, or other hazards.

## 1. Fresh install and onboarding

- Delete prior app installation.
- Install and launch.
- Confirm dark welcome sheet appears.
- Confirm it cannot be swiped away.
- Verify all text fits at default Dynamic Type.
- Tap Start exploring.
- Relaunch and confirm onboarding does not return.

## 2. Permission states

Test clean installs or reset permissions for:

- precise location granted
- approximate location granted
- location denied
- global Location Services disabled
- Motion & Fitness denied
- all requested permissions granted

Confirm no crash, stuck sheet, blank navigation, or misleading value appears.

## 3. Compass and heading

- Place phone flat away from metal/electronics.
- Rotate through north, east, south, west.
- Compare against a trusted compass with local declination considered.
- Confirm dial moves smoothly and labels wrap around 359°/0°.
- Trigger/complete system calibration if shown.
- Test portrait, landscape left, and landscape right; record the known heading-orientation limitation.
- Bring a magnet/metal object nearby only in a controlled setup and confirm the reading changes, reinforcing the interference caveat.

## 4. GPS metrics

- Test outdoors with clear sky.
- Confirm coordinate appears and can be selected/copied.
- Confirm reported accuracy improves after acquisition.
- Compare altitude against a known reference while acknowledging GPS vertical error.
- Walk safely and verify speed is non-negative.
- Remain stationary and observe jitter behavior.

## 5. Beacons and navigation

- Save current position as every beacon kind.
- Confirm blank names cannot save.
- Manually enter boundary coordinates.
- Confirm invalid latitude/longitude disables save.
- Start navigation to a beacon.
- Confirm tab switches to Navigate.
- Confirm distance is near zero at the saved point.
- Move at least 50–100 m in a safe location and verify distance/bearing response.
- Relaunch and confirm beacons and active selection persist.
- Delete the active beacon and confirm navigation clears.
- Deny location and verify stored rows remain without distance.

## 6. Barometer/weather

On a barometer-equipped iPhone:

- Confirm current pressure appears.
- Confirm one stored chart point appears.
- Keep the app foregrounded long enough to cross a 15-minute boundary and verify another point is recorded.
- Change physical elevation (stairs/elevator) and verify relative altitude direction.
- Relaunch and confirm pressure history persists while relative altitude resets.
- Recognize that a complete three-hour trend requires time; do not modify production constants just to force a manual result.

## 7. Astronomy

- Confirm times appear with precise location.
- Compare sunrise/sunset against a trusted ephemeris for the same coordinate/date/time zone.
- Test today, a future date, and a past date.
- Test before sunrise, during daylight, and after sunset if practical.
- Change device time zone and confirm display follows device settings.
- Use a simulated/high-latitude location to exercise no-horizon-crossing behavior.
- Compare moon name/illumination as an approximation, not exact ephemeris output.

## 8. Flashlight/SOS

- Verify torch toggles on/off.
- Navigate away and confirm it turns off.
- Run SOS and visually confirm three short, three long, three short pulses once.
- Stop mid-sequence and confirm immediate cancellation/off state.
- Lock/suspend the app during operation and document system behavior.
- Monitor heat during repeated tests.

## 9. Bubble level

- Compare flat surface against a known bubble level.
- Verify pitch/roll signs and bubble directions.
- Confirm green Level state only near center.
- Test with/without the normal phone case.
- Test maximum offset beyond 45°.

## 10. Lightning timer

- Simulate flash/thunder taps using a stopwatch; do not wait for a real storm.
- At 1 second, expect about 343 m.
- At 5 seconds, expect about 1.715 km before localized formatting.
- Verify Measure again starts a new interval.
- Confirm safety warning remains visible.

## 11. Water timer

- Below/at 1,981 m: verify 1:00.
- Above 1,981 m using a simulated location: verify 3:00.
- Verify progress reaches completion based on elapsed time.
- Background and foreground the app; confirm wall-clock elapsed behavior.
- Deny location and verify the documented one-minute fallback.

## 12. Packing list

- Verify five defaults on clean install.
- Add via Return and plus button.
- Toggle, reorder, and delete.
- Relaunch and confirm all state/order persists.
- Test empty list and long item names.

## 13. Pedometer

- Note initial count.
- Walk a manually counted number of steps.
- Confirm count increases reasonably.
- Verify estimated distance equals steps × 0.76 m.
- Test across local midnight if doing endurance validation.
- Deny Motion & Fitness and confirm graceful unavailable display.

## 14. Converter

- 1 km -> 0.62 mi displayed
- 0°C -> 32.00°F
- 100°C -> 212.00°F
- 1 kg -> 2.20 lb
- test negative temperature, zero, decimal input, and large input

## 15. Persistence and lifecycle

- Force-quit and relaunch.
- Reboot device and relaunch.
- Upgrade from an earlier build without deleting data.
- Change system clock/time zone and review pressure/astronomy behavior.
- Clear/delete app data and confirm clean defaults.

## 16. Accessibility and layout

- VoiceOver through every tab and tool.
- Largest accessibility text size.
- Bold Text, Button Shapes, Increase Contrast, Reduce Motion.
- Portrait and permitted landscape orientations.
- At least one iPad Simulator/device size.
- Light/dark system changes; confirm the app remains intentionally dark.

## Exit criteria

- No crash, data corruption, permission dead end, stuck torch, or materially misleading calculation.
- All safety-critical limitations are visible where appropriate.
- Known deviations are filed and assessed before release.
