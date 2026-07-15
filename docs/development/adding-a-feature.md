# Adding a feature

Use this sequence so new field tools remain consistent, offline, testable, and safe.

## 1. Define the field problem

Document:

- who uses it and in what field situation
- the decision it assists
- required sensor/data
- behavior without permission/hardware
- offline behavior
- scientific/technical basis and accuracy limits
- safety consequences if wrong

Do not start with a screen mockup alone.

## 2. Select the owning layers

Typical mapping:

| Need | Location |
| --- | --- |
| Codable domain value | `Models/` |
| Shared persistent state | `AppStore` or a new scoped store |
| Apple hardware API | `Services/` |
| Pure math/formatting | `Utilities/` |
| Shared visual component | `Views/Components/` |
| Feature screen | `Views/<Feature>/` |
| Tool catalog entry | `ToolsView` |
| Permission description | `Info.plist` |
| Unit tests | `SurvTests/` |

If a feature is large, create its own observable model/store rather than expanding `AppStore` indefinitely.

## 3. Design unavailable states first

Answer:

- What does Simulator show?
- What if hardware is absent?
- What if permission is denied/restricted?
- What if the first reading has not arrived?
- What if data is stale?
- What if the user changes Settings while the app is alive?
- What if time zone/system clock changes?

Never replace missing sensor data with a realistic-looking fabricated reading.

## 4. Isolate and test calculations

Put formulas in a utility with explicit inputs/outputs and units. Add fixtures for:

- normal values
- boundaries
- negative/zero values
- extreme coordinates/dates
- invalid/unavailable conditions
- locale-independent numeric results

Keep localized formatting separate from core numeric assertions where possible.

## 5. Decide persistence deliberately

Specify:

- key/schema
- data volume
- retention/pruning
- write frequency
- migration from older versions
- deletion/export behavior
- backup/privacy implications

Do not put large or high-frequency data into `UserDefaults` merely because `AppStore` already uses it.

## 6. Add UI and navigation

- Reuse `FieldCard`, `MetricView`, `SectionHeading`, `PrimaryButtonStyle`, and `SensorUnavailableView` where appropriate.
- Use SurvTheme tokens.
- Use native controls and SF Symbols.
- Support Dynamic Type.
- Provide accessibility labels for custom instruments.
- Make safety/accuracy limits visible near the decision, not only in About.

To add a small tool, add its `ToolLink` in `ToolsView`. A major top-level domain may justify a new tab only after reviewing tab capacity and navigation hierarchy.

## 7. Review permissions and lifecycle

If a new permission is needed:

- add a precise usage description
- request it just in time
- document denied behavior
- add manual test cases
- update privacy/release docs

If background execution is needed, treat it as an architecture/product change: document battery, privacy, iOS constraints, indicators, failure recovery, and user controls.

## 8. Update target membership

Confirm every new Swift/resource file belongs to the correct target. Verify in Build Phases and through a clean command-line build.

## 9. Validate

- unit tests
- Debug and Release builds
- Simulator layout/navigation
- physical sensor behavior
- denied/unavailable states
- persistence across restart/upgrade
- accessibility settings
- offline mode with Wi-Fi/cellular disabled
- energy use for long-running sensors

## 10. Update documentation

At minimum update:

- docs index if a new document is added
- feature specification
- architecture/data flow if state/services change
- algorithms/constants
- permission/privacy inventory
- automated/manual test plans
- limitations/roadmap
- release checklist implications

## Feature review template

```markdown
### Outcome

### User scenario

### Inputs and units

### Algorithm/source and tolerance

### State and persistence

### Permissions/hardware

### Offline behavior

### Unavailable/error behavior

### Safety limitations

### Automated tests

### Physical-device tests

### Privacy/release impact
```
