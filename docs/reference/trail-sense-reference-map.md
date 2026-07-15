# Trail Sense reference map

Surv is an independent native iOS implementation. Trail Sense provides the reference product philosophy, field-tool taxonomy, offline requirement, privacy posture, and information hierarchy. Android source code is not compiled into Surv.

## Product principles carried forward

| Trail Sense principle | Surv implementation |
| --- | --- |
| Useful without Internet | no runtime networking code; local calculations and storage |
| Phone sensors as field tools | Core Location, Core Motion, barometer, pedometer, torch |
| Save places and navigate back | local beacons, initial bearing, direct distance, compass target |
| Pressure-based weather awareness | 48-hour local pressure history and tendency |
| Sun/moon planning | local sunrise, sunset, daylight, approximate moon phase |
| Practical small tools | level, lightning distance, boil timer, packing, conversion, flashlight |
| Location stays on device | no application server or sync layer |
| Backup equipment warning | onboarding and About safety language |

## Interaction patterns referenced

- dark instrument-like surface
- orange north/attention accent
- persistent bottom tool categories
- large sensor readouts
- card-based secondary metrics
- saved beacon workflow
- visual pressure history
- date-selectable solar overview
- grid-based tool catalog

The actual iOS implementation uses TabView, NavigationStack, List, Form, Swift Charts, SF Symbols, and Apple sensor APIs rather than reproducing Android UI classes.

## Current feature comparison

| Area | Trail Sense reference | Current Surv status |
| --- | --- | --- |
| Compass/navigation | extensive navigation modes | core live heading, coordinate, metrics, target bearing |
| Beacons | grouping, icons, import/export, map integration | local create/list/delete/select with seven types |
| Paths/backtrack | route recording and retracing | not implemented |
| Maps/offline maps | multiple map workflows/layers | not implemented |
| Weather | sensor history and broader weather tooling | local pressure chart/tendency only |
| Astronomy | sun, moon, events, richer views | rise/noon/set, daylight, approximate moon phase |
| Flashlight | multiple signaling modes | continuous torch and one-shot SOS |
| Level | bubble level | implemented |
| Pedometer | richer tracking | current-day steps and generic distance estimate |
| Packing | lists and pack planning | one persistent checklist |
| Convert | many units/formats | three one-way conversions |
| Water purification | timer/service behavior | foreground boil timer |
| Survival/field guides | licensed guide content | intentionally not included |
| Plugins | Android plugin architecture | not implemented |

## Licensing and attribution

Trail Sense is MIT licensed. The notice copied from the reference repository is retained in `THIRD_PARTY_NOTICES.md`. Trail Sense's separately licensed survival-guide material is not copied into Surv.

The About screen states that:

- feature selection and interaction patterns are inspired by Trail Sense
- Surv is independent
- Surv is not affiliated with Trail Sense
- Trail Sense copyright belongs to Kyle Corry

## Rebranding boundary

The reference project asks copies to change the app name, package name, and support identity. Surv uses a different app name and will require a unique production bundle identifier before signing/distribution. Final artwork should also be unique.
