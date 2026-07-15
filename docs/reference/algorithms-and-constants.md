# Algorithms and constants

This document records calculation behavior exactly enough to reproduce tests and review future changes.

## Degree normalization

```text
value = degrees remainder 360
normalized = value < 0 ? value + 360 : value
```

Result is in `[0, 360)`.

## Cardinal direction

Eight labels divide the circle into 45° sectors:

```text
index = integer((normalizedDegrees + 22.5) / 45) modulo 8
labels = N, NE, E, SE, S, SW, W, NW
```

The 22.5° offset rounds to the nearest sector.

## Initial great-circle bearing

For start latitude `φ1`, end latitude `φ2`, and longitude difference `Δλ`, all in radians:

```text
y = sin(Δλ) × cos(φ2)
x = cos(φ1) × sin(φ2) − sin(φ1) × cos(φ2) × cos(Δλ)
bearing = normalizeDegrees(atan2(y, x) converted to degrees)
```

This is the initial bearing from start to end, not a constant rhumb-line heading.

## Distance

Distance delegates to `CLLocation.distance(from:)`, returning meters. Display uses Foundation `Measurement` formatting with road usage for general distance and abbreviated units for altitude. Output therefore respects the device locale/measurement system.

## Pressure tendency

1. Take the last sample as latest.
2. Define target time as latest date minus three hours.
3. Select the stored sample with minimum absolute time difference from that target.
4. Require more than 30 minutes between selected sample and latest.
5. Compute `change = latest.hPa - earlier.hPa`.
6. Classify using strict ±1.5 hPa thresholds.

Because the nearest sample is used, the displayed label says `/ 3h` even when sparse data makes the actual interval differ from exactly three hours. If accuracy here becomes important, surface the true interval and constrain acceptable target distance.

## Sunrise and sunset

The calculator is a compact solar-event approximation:

1. Get ordinal day of year `N`.
2. Convert longitude to hours: `lngHour = longitude / 15`.
3. Approximate event time using 06:00 for rise or 18:00 for set.
4. Compute mean anomaly: `M = 0.9856t - 3.289`.
5. Compute and normalize true longitude using first/second anomaly corrections.
6. Compute right ascension using `atan(0.91764 × tan(L))`, correct quadrant, then convert to hours.
7. Compute declination with `sinDec = 0.39782 × sin(L)`.
8. Compute hour-angle cosine using zenith `90.833°`.
9. Return no event if the cosine falls outside `[-1, 1]`.
10. Select the rising or setting hour angle.
11. Compute local mean time and raw UTC hour.
12. Preserve UTC day rollover and create a UTC `Date` from the selected local calendar date.

Solar noon is not calculated from the equation of time independently; it is the halfway instant between the computed rise and set.

## Moon phase

Reference instant:

```text
Unix timestamp 947,182,440
```

Synodic month:

```text
29.53058867 days × 86,400 seconds/day
```

Elapsed time is reduced modulo one lunar month to a fraction in `[0, 1)`. Illumination is approximated as:

```text
illumination = 0.5 × (1 − cos(2π × fraction))
```

Eight displayed phases use boundaries spaced at one-eighth of a cycle, centered around new and full moon.

## Lightning distance

```text
distanceMeters = flashToThunderSeconds × 343
```

343 m/s is an approximate speed of sound. Environmental effects are ignored.

## Water timer

```text
altitude > 1,981 meters ? 180 seconds : 60 seconds
```

When location is absent, the implementation substitutes altitude zero.

## Step-distance estimate

```text
distanceMeters = steps × 0.76
```

No user-specific stride calibration is applied.

## Unit conversions

```text
miles = kilometers × 0.621371
fahrenheit = celsius × 9 / 5 + 32
pounds = kilograms × 2.20462
```

## Level mapping

```text
degrees = radians × 180 / π
visualOffsetFraction = clamp(degrees / 45, -1, 1)
level = abs(pitchDegrees) < 1 AND abs(rollDegrees) < 1
```

## Compass rendering constants

- 72 total ticks
- 5° between ticks
- a major tick every sixth tick, or 30°
- heading animation duration: approximately 0.18 seconds
