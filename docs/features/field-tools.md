# Field tools

The Tools tab presents a two-column SwiftUI grid. Each tile pushes a native detail screen inside the tab's `NavigationStack`.

## Flashlight and SOS

### Standard torch

- A large circular button toggles the physical torch.
- Enabled intensity is capped at 70% or the hardware maximum, whichever is lower.
- The torch is turned off when the view disappears.
- Hardware/configuration failure changes the UI to unavailable.

### SOS sequence

The SOS action emits international Morse SOS:

```text
... --- ...
```

Timing constants:

- short flash: 200 ms
- long flash: 600 ms
- normal inter-element gap: 200 ms
- gap after each group of three: 600 ms

The current implementation sends the nine-element sequence once. It does not loop indefinitely. Leaving the screen or tapping Stop cancels the task and disables the torch.

Safety: visual SOS is line-of-sight and can consume battery. Do not assume it was seen.

## Bubble level

Inputs are device-motion roll and pitch.

- Values display in signed degrees with one decimal.
- The bubble reaches the visual edge at ±45°.
- Values beyond ±45° remain clamped at the edge.
- The bubble turns green and reports “Level” when both absolute angles are below 1°.

The level depends on the phone's physical geometry and case. Calibrate expectations against a known level surface before field use.

## Lightning distance

Workflow:

1. Tap “I saw a flash” at visible lightning.
2. The screen counts elapsed seconds.
3. Tap “I heard thunder.”
4. Distance is estimated as elapsed seconds × 343 meters.
5. “Measure again” immediately begins a new measurement at the tap time.

The speed of sound varies with temperature, humidity, and wind. The app emphasizes seeking shelter whenever thunder is audible. It is not a lightning detector.

## Water boil timer

The timer selects a duration from current `CLLocation.altitude`:

| Reported altitude | Timer |
| --- | --- |
| Up to and including 1,981 m | 1 minute |
| Above 1,981 m (6,500 ft) | 3 minutes |

Start the timer only after reaching a rolling boil. It uses an absolute start `Date`, so SwiftUI rendering pauses do not lose elapsed wall-clock time. The current implementation does not schedule a notification, sound, or haptic when the timer completes.

If location is absent, altitude defaults to zero and the one-minute duration is selected. Users at high altitude must not rely on that fallback.

Boiling addresses many biological hazards; it does not remove chemical contamination or sediment.

## Packing list

- Starts with five essential example items on first use.
- A text field and plus button add items.
- Return submits the field.
- Toggles mark items packed and apply strikethrough styling.
- The section header reports packed count and total.
- Edit mode enables reorder and deletion.
- Every mutation persists immediately.

Current limitations: one list only, no quantities, weights, categories, templates, reset, export, or trip association.

## Pedometer

- Displays today's framework-provided step count.
- Estimates distance using `steps × 0.76 m`.
- Clearly labels the distance as an estimate.

There is no stride calibration, goal, history, workout session, pause control, pace, or background service managed by Surv.

## Unit converter

The segmented picker offers:

- kilometers to miles: `km × 0.621371`
- Celsius to Fahrenheit: `°C × 9 / 5 + 32`
- kilograms to pounds: `kg × 2.20462`

Output is shown with two fractional digits. The current tool is one-way; swapping input/output units is not implemented.

## About and safety

The About screen records:

- Surv's offline/native description
- navigation and sensor safety warnings
- local-only application behavior
- Trail Sense inspiration and independence
- Trail Sense copyright attribution

The full MIT notice is in the repository root's `THIRD_PARTY_NOTICES.md`.
