# Weather and astronomy

Both features operate without a network connection. Weather is a pressure-tendency aid rather than a remote forecast. Astronomy derives values from local date and coordinates.

## Weather tab

### Data acquisition

When the device supports relative altitude, `CMAltimeter` publishes pressure and relative-altitude updates. Pressure is converted from kPa to hPa. `SurvApp` observes every non-nil pressure publication, while `AppStore` limits persistence to one reading per 15 minutes and retains a rolling 48 hours.

If no stored pressure exists, the view shows a waiting/unavailable explanation. This is expected in Simulator and on devices without a barometer.

### Pressure tendency

The most recent sample is compared with the sample nearest to three hours earlier. A trend is not produced until the two selected readings are more than 30 minutes apart.

| Three-hour change | Classification | Symbol |
| --- | --- | --- |
| Greater than +1.5 hPa | Rising | `arrow.up.right` |
| Less than -1.5 hPa | Falling | `arrow.down.right` |
| Between thresholds | Steady | `arrow.right` |
| Insufficient history | Learning | `ellipsis` |

The header text intentionally says pressure is rising/falling rather than promising specific weather.

### Chart

Apple Charts renders:

- a Catmull–Rom interpolated line
- a gradient area down to one hPa below the lowest visible sample
- a point for each stored sample
- leading pressure axis
- roughly four hour labels on the time axis

The chart displays only available readings; gaps are not synthetically filled.

### Details

- current pressure, when the live sensor value exists
- trend title and signed three-hour change
- relative altitude since this session began

The interpretation card warns that elevation changes also alter pressure. Walking uphill or driving between elevations can resemble a meteorological pressure trend.

### Weather limitations

- no remote forecast or current weather
- no temperature sensor reading
- no humidity, precipitation, cloud identification, or severe-weather alert
- no sea-level pressure calibration
- no continuous background pressure monitor
- no compensation for the user's altitude movement
- sparse history until the app spends time active

## Astronomy tab

### Inputs

- selected calendar date, defaulting to launch/current date
- current latitude and longitude
- current wall-clock time for the sun-position marker and “until sunset” summary

Without location, the screen offers the app's location-request action. No remote ephemeris is fetched.

### Solar events

`AstronomyCalculator` returns optional:

- sunrise
- solar noon, defined as the midpoint between computed sunrise and sunset
- sunset

The algorithm uses a 90.833° zenith, accounting approximately for atmospheric refraction and the sun's apparent radius. It also carries UTC day rollover for longitudes whose event falls on the previous/next UTC day.

At polar locations/dates where the hour-angle cosine is outside `-1...1`, sunrise and sunset are `nil`. The UI explains that the sun does not cross the horizon rather than displaying an invalid time.

### Solar visualization

The sun card draws:

- a dashed quadratic arc from sunrise to sunset
- a horizontal horizon line
- a sun marker based on elapsed fraction between rise and set
- sunrise/sunset labels

The marker clamps to the beginning or end when the current time lies outside daylight. For today, the summary reports time until sunset while currently between sunrise and sunset. Otherwise it reports total daylight duration.

### Moon phase

Moon phase uses the elapsed fraction of a 29.53058867-day synodic month from a known new-moon reference. The screen shows:

- one of eight phase names
- a matching SF Symbol
- estimated illuminated percentage

This is a useful planning approximation, not a full high-precision lunar ephemeris. It does not compute moonrise, moonset, altitude, azimuth, libration, eclipses, or terrain obstruction.

### Date and time zones

Solar calculations use the selected date's year/month/day in the provided calendar, perform the event calculation in UTC, then display the resulting `Date` using the device's current locale and time zone.

Travel caveat: the app uses the current device time zone. If the time zone setting does not match the selected coordinate, displayed local clock times will not represent that coordinate's civil time.
