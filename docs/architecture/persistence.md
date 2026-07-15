# Persistence

`AppStore` uses Codable JSON payloads stored in the app's standard `UserDefaults` suite. This is suitable for the current small arrays and preferences, but it is not intended for high-frequency route logs, large notes, images, map files, or long-term sensor databases.

## Stored keys

| Key | Encoded type | Default | Retention |
| --- | --- | --- | --- |
| `surv.beacons` | `[Beacon]` JSON data | Empty array | Until user deletion/app removal |
| `surv.pressure` | `[PressureSample]` JSON data | Empty array | Rolling 48 hours |
| `surv.packing` | `[PackingItem]` JSON data | Five default items | Until edits/app removal |
| `surv.activeBeacon` | UUID string | `nil` | Until cleared/deleted/app removal |
| `surv.hasSeenWelcome` | Boolean | `false` | Until app data removal |

## Default packing list

The first launch creates:

1. Water
2. Paper map and compass
3. First aid kit
4. Headlamp
5. Extra layer

Once persisted, the defaults are not merged back into a user's list.

## Encoding behavior

- Arrays use `JSONEncoder` and are written as `Data` values.
- Arrays use `JSONDecoder` on initialization.
- Encoding failures are ignored and leave the previous defaults value in place.
- Missing or undecodable data falls back to an empty/default value.
- The active beacon is stored as a UUID string rather than a JSON payload.

## Referential behavior

`activeBeaconID` is resolved dynamically against the current beacon array. Deleting a beacon clears the active ID when that ID was among the removed indexes. If storage becomes inconsistent and an ID has no matching beacon, `activeBeacon` simply returns `nil` and navigation shows no active target.

## Pressure policy

`recordPressure` accepts a reading only when the newest stored reading is at least 15 minutes old. After appending it, samples earlier than `now - 48 hours` are removed.

Consequences:

- foreground callback frequency does not translate into high-frequency disk writes
- the weather chart remains bounded
- app suspension creates gaps
- clock changes can affect cadence and retention because wall-clock `Date` values are used

## Privacy and backup implications

`UserDefaults` is inside the application sandbox. Surv does not transmit it. Depending on the user's device backup settings and Apple's platform behavior, app-container data may be included in encrypted device/iCloud backups. “Local-only” means the app itself has no sync or upload implementation; it does not claim that the operating system never backs up the container.

## When to migrate away from UserDefaults

Use a structured store such as SwiftData or SQLite before adding:

- recorded GPS paths
- thousands of beacons
- attachments or photos
- searchable notes
- multiple packing lists with item metadata
- dense pressure or weather observations
- schema relationships and queries

## Migration requirement

Changing Codable property names, removing enum cases, or altering associated data can make old JSON undecodable. Before shipping a model change:

1. Preserve coding keys or add custom decoding.
2. Add fixtures from the previous release.
3. Test clean install and upgrade paths.
4. Decide whether fallback data loss is acceptable.
5. Version the stored payload if multiple migrations are expected.
