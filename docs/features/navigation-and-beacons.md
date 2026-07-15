# Navigation and beacons

## Navigate tab

`CompassView` combines heading, position, an optional saved target, and field metrics. It is intentionally a compass/navigation instrument rather than an online map.

### Heading summary

The header displays:

- heading rounded to the nearest whole degree
- one of eight cardinal/intercardinal labels
- current latitude and longitude to five decimal places when available
- “Waiting for location” while no accepted `CLLocation` exists

Coordinates support text selection so the user can copy them through standard iOS interactions.

### Compass dial

The dial contains 72 ticks at 5° intervals. Every sixth tick is a major 30° tick. The cardinal letters sit at 0°, 90°, 180°, and 270°, with north highlighted orange.

The scale rotates by negative device heading, leaving the central direction pointer fixed. A short ease-out animation smooths heading updates.

When a beacon is active, an orange map-pin marker is placed on the scale at its absolute bearing. Because the complete scale rotates with device heading, the marker's screen position communicates the turn needed to face the target.

### Active navigation card

The card appears only when both conditions are true:

- `AppStore.activeBeacon` resolves to a stored beacon
- a current location is available

It shows beacon icon, name, formatted distance, whole-degree bearing, and cardinal direction. The close button clears `activeBeaconID`; it does not delete the beacon.

If no beacon is active, the card explains how to choose a saved place.

### Live metrics

| Metric | Source | Display behavior |
| --- | --- | --- |
| Altitude | `CLLocation.altitude` | Localized abbreviated length |
| Speed | `CLLocation.speed` | Negative values clamped to `0`, displayed in m/s with one decimal |
| Steps today | `CMPedometer` | Localized integer or em dash |
| GPS accuracy | `horizontalAccuracy` | Rounded meters with `±` prefix |

### Saving the current location

The navigation toolbar's save-location button is disabled until a location exists. It opens `AddBeaconView` prefilled with:

- current latitude
- current longitude
- current altitude

The user must provide a nonblank name. Latitude must remain in `-90...90`, and longitude in `-180...180`.

## Beacon model

A beacon stores:

- stable UUID
- name
- latitude and longitude
- optional elevation
- optional free-form note represented as a non-optional string
- kind
- creation date

Available kinds and SF Symbols are:

| Kind | Label | Symbol |
| --- | --- | --- |
| `camp` | Camp | `tent.fill` |
| `car` | Vehicle | `car.fill` |
| `water` | Water | `drop.fill` |
| `trail` | Trail | `figure.hiking` |
| `viewpoint` | Viewpoint | `binoculars.fill` |
| `warning` | Warning | `exclamationmark.triangle.fill` |
| `custom` | Other | `mappin` |

## Beacons tab

### Empty state

An empty store shows an explanation and Add Beacon action.

### List state

Each row shows:

- kind icon
- beacon name
- kind label
- current straight-line distance when location is available
- Navigate or Active button

Swipe-to-delete is enabled. Deleting the active beacon also clears active navigation.

The footer states that beacons and coordinates are stored on-device.

### Starting navigation

Tapping Navigate persists the beacon ID, then switches the root tab to Navigate. The app does not calculate a route, account for obstacles, follow roads/trails, or provide turn-by-turn directions. Bearing and distance are direct geodesic aids.

## Location-denied behavior

- The compass heading can still update if the hardware/framework provides it.
- Coordinates and location metrics remain unavailable.
- The current-location beacon button is disabled.
- Manually entered beacons remain viewable and editable only through the current add flow; editing an existing beacon is not implemented.
- Beacon distance and target bearing are unavailable.
- Astronomy requests location separately through its empty state.

## Accuracy and safety notes

- GPS accuracy varies with sky view, terrain, device state, and interference.
- A compass can be disturbed by magnets, vehicles, electronics, rock, and metal equipment.
- True heading availability depends on location services and sensor conditions; magnetic heading is the fallback.
- Straight-line distance is not hiking distance.
- A saved phone coordinate is not a replacement for a paper map and physical compass.

## Current limitations

- no map or offline map file support
- no path recording or backtrack service
- no GPX import/export
- no beacon editing, grouping, search, or sharing
- no declination display/calibration UI
- no waypoint arrival threshold or alert
- no background location
- no heading-orientation adjustment in landscape
