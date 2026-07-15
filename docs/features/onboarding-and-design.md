# Onboarding, navigation shell, and design system

## Welcome experience

The first launch presents a full-height sheet over the five-tab shell. It cannot be interactively dismissed. The content communicates:

- navigation using heading, GPS, and saved places
- offline operation and local field data
- the requirement to carry backup maps and equipment

“Start exploring” persists `surv.hasSeenWelcome = true`, which dismisses the sheet. There is currently no in-app reset control; clearing app data or changing the defaults key shows it again.

## Tab navigation

| Position | Label | Symbol | Purpose |
| --- | --- | --- | --- |
| 1 | Navigate | `location.north.circle.fill` | compass and active beacon |
| 2 | Weather | `cloud.sun.fill` | pressure chart/tendency |
| 3 | Sky | `sparkles` | solar and lunar information |
| 4 | Beacons | `mappin.and.ellipse` | saved locations |
| 5 | Tools | `square.grid.2x2.fill` | field-tool catalog |

The selected tab is transient and resets to Navigate on a cold launch. Active beacon selection persists independently.

## Color tokens

Defined in `SurvTheme`:

| Token | RGB approximation | Usage |
| --- | --- | --- |
| `background` | `(0.035, 0.047, 0.059)` | app-level dark background |
| `surface` | `(0.105, 0.125, 0.153)` | cards and list rows |
| `elevated` | `(0.155, 0.180, 0.220)` | controls/icon containers |
| `accent` | `(1.000, 0.480, 0.100)` | north, primary actions, warnings |
| `sky` | `(0.570, 0.720, 0.980)` | neutral sensor information |
| `success` | `(0.350, 0.720, 0.460)` | positive/level states |

The asset-catalog AccentColor duplicates the orange accent for platform controls. Keep code and asset values synchronized if rebranding.

## Shared components

### FieldCard

- 16-point content padding
- maximum available width
- leading alignment
- 20-point continuous rounded rectangle
- `surface` fill

### MetricView

Standard icon/value/label row with blue icon, monospaced value digits, and secondary caption.

### SectionHeading

Bold title plus optional secondary subtitle.

### PrimaryButtonStyle

Full-width, 14-point vertical padding, headline type, black label, orange background, and 14-point corner radius.

### SensorUnavailableView

Consistent sensor empty/failure state with icon, headline, explanation, and optional action.

### `fieldBackground()`

Applies the dark background behind scrolling or list content and extends it through safe areas.

## Typography and accessibility

- System fonts and SF Symbols are used throughout.
- Important numeric readouts use monospaced digits.
- The compass is exposed as one summarized accessibility element.
- The target marker and stop-navigation button have explicit accessibility labels.
- Native Button, Toggle, List, Form, Picker, TabView, NavigationStack, and DatePicker controls preserve platform accessibility behavior.

## Accessibility work still required

- test all screens at the largest Dynamic Type sizes
- test VoiceOver order and action naming on physical hardware
- verify color contrast in both normal and increased-contrast settings
- add alternatives for information communicated only through color
- test Reduce Motion; the compass and level currently animate without consulting that setting
- verify Switch Control and Voice Control
- audit landscape and iPad layouts

## Appearance

The app explicitly requests dark mode. It does not currently offer system/light/dark selection. This matches the reference's field-instrument aesthetic but should be reevaluated for bright daylight legibility and accessibility.
