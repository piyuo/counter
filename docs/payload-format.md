# Piyuo Counter Data Format

**Schema Version: 2**

The canonical measurement format is shared by local storage, Piyuo Cloud, and
customer-owned servers. This document describes the JSON upload contract.

## 1. Overview

AI detection and tracking run on the device. Measurements are collected in
five-minute observation windows, each with a `target` of `people` or `vehicle`.
Uploads contain aggregated counts, occupancy, visit-duration statistics, and
associated metadata; they do not contain video, images, audio, or individual
tracking IDs. User-configured metadata such as area names and project IDs is
included where configured.

The default upload schedule is hourly and configurable. Queued requests contain
observations for one business-local date. Failed queued uploads remain pending
for later upload runs, but delivery is not guaranteed. A user-triggered resend
is a one-shot attempt; a failure requires another resend action.

The upload queue retains pending and uploaded records for up to seven days,
pruning by enqueue time when an upload run executes. Pending records older than
that are deleted rather than retried. This limit applies to the upload queue,
not local historical summaries; the current local-history path has no automatic
seven-day deletion.

## 2. Upload Request

```json
{
  "schema": 2,
  "deviceId": "041bfec6-8923-4b09-be5f-0fd11d3df7f5",
  "projectId": "project-42",
  "assignId": "device-17",
  "observations": [
    {
      "target": "people",
      "granularity": "minutes5",
      "year": 2026,
      "month": 7,
      "day": 13,
      "hour": 19,
      "minute": 20,
      "confidenceSum": 2.61,
      "confidenceSampleCount": 3,
      "coveredSeconds": 300,
      "areas": [
        {
          "areaId": 0,
          "areaName": "Global",
          "passBy": 2.0,
          "stagnant": 1.0,
          "entry": 0.0,
          "exit": 0.0,
          "appear": 2.0,
          "disappear": 1.0,
          "occupancySampleCount": 3000,
          "occupancySum": 2500,
          "occupancySumSquares": 2700,
          "occupancyMax": 2,
          "occupancyLast": 0,
          "dwellSampleCount": 2,
          "dwellSumSeconds": 600,
          "dwellMaxSeconds": 480,
          "dwellHistogram": [0, 0, 0, 1, 1, 0, 0, 0],
          "presenceSampleCount": 2,
          "presenceSumSeconds": 250
        }
      ],
      "frameCount": 3000
    }
  ]
}
```

| Field | Type | Always Emitted | Description |
|---|---|---:|---|
| `schema` | Integer | Yes | Payload schema version. |
| `deviceId` | String | Yes | Identifier of the sending device. |
| `projectId` | String | No | Project identifier; omitted when not configured. |
| `assignId` | String | No | Assignment identifier; omitted when not configured. |
| `observations` | Array of objects | Yes | Five-minute observations for this request. |

Requests contain no more than 1,008 observations. Within a delivery pass,
requests are sent in ascending business-date order. Within a date,
observations retain their input order (queue order for queued uploads and
selection order for user-triggered resends). Ordering across queue batches or
retries is not guaranteed. The array is not guaranteed to be sorted by
observation time fields. Consumers must use each observation's date and time,
not array position, to determine chronology.

`projectId` and `assignId` are optional and are omitted, not set to `null`,
when unavailable. Authentication is carried by the transport, not by this
JSON envelope.

## 3. Observation

An observation describes one five-minute window. The canonical writer emits
every field except optional `isWeekend`. Defaults describe decoder behavior
when a field is absent or null; they do not make an otherwise emitted field
optional in a public request.

| JSON field | Type | Always Emitted | Default / range / units and meaning |
|---|---|---:|---|
| `target` | String | Yes | `people` or `vehicle`; category captured at collection time, not inferred from later device settings. |
| `granularity` | String | Yes | `minutes5` for uploads; the canonical enum also includes `hour`, `day`, `month`, and `year`. If omitted by a compatible reader, defaults to `minutes5`. |
| `year` | Integer | Yes | Business-local calendar year. |
| `month` | Integer | Yes | Business-local month, 1–12. |
| `day` | Integer | Yes | Valid day of month for the given year and month. |
| `hour` | Integer | Yes | Business-local hour, 0–23. |
| `minute` | Integer | Yes | Window start minute, 0, 5, …, 55. |
| `confidenceSum` | Number | Yes | Default 0. Sum of confidence ratios, each 0–1; rounded to at most 2 decimal places when serialized. |
| `confidenceSampleCount` | Integer | Yes | Default 0. Number of confidence samples in `confidenceSum`; not a count of unique objects. |
| `coveredSeconds` | Integer | Yes | Default 0. Seconds with valid detection data, 0–300 for a five-minute window. |
| `areas` | Array of objects | Yes | Per-area measurements, including Global area 0. |
| `frameCount` | Integer | Yes | Number of processed video frames in the window. |
| `isWeekend` | Boolean | No | Omitted when unset. When present, explicitly identifies the business-day category; otherwise derive it from the date. |

`id`, `businessDate`, `expectedSeconds`, `confidenceRatio`, and
`coverageRatio` are not serialized. `AreaActivity` means and variance are also
derived values, not wire fields. Their formulas are in [Aggregation](#5-aggregation).

The canonical granularity values are `minutes5`, `hour`, `day`, `month`, and
`year`; uploads use `minutes5`. For aggregate observations, unused date/time
components are `-1`: hourly uses `minute`; daily uses `hour` and `minute`;
monthly uses `day`, `hour`, and `minute`; yearly uses `month`, `day`, `hour`,
and `minute`.

## 4. AreaActivity

Every serialized area object includes all the following fields. Metric
defaults describe decoder behavior when a value is absent or null; Schema 2
writers still emit those fields.

| JSON field | Type | Always Emitted | Default / units and meaning |
|---|---|---:|---|
| `areaId` | Integer | Yes | Configured area identifier; `0` is the Global scene. |
| `areaName` | String | Yes | Configured area name. |
| `passBy` | Number | Yes | 0. Tracks first contacting the area during this window. |
| `stagnant` | Number | Yes | 0. Tracks reaching the configured lingering threshold while in the area. |
| `entry` | Number | Yes | 0. Tracks first observed outside a local area, then inside it; always 0 for Global. |
| `exit` | Number | Yes | 0. Tracks first observed inside a local area, then outside it; always 0 for Global. |
| `appear` | Number | Yes | 0. Tracks first detected with their center inside the area. |
| `disappear` | Number | Yes | 0. Tracks last seen inside, then absent long enough to meet the configured threshold. |
| `occupancySampleCount` | Integer | Yes | 0. Number of occupancy samples; sampled once per processed frame and normally equals `frameCount`. |
| `occupancySum` | Integer | Yes | 0. Sum of object counts across occupancy samples. |
| `occupancySumSquares` | Integer | Yes | 0. Sum of squared object counts across occupancy samples. |
| `occupancyMax` | Integer | Yes | 0. Maximum object count in any sample. |
| `occupancyLast` | Integer | Yes | 0. Latest valid occupancy sample; use the sample count to distinguish no sample from measured zero. |
| `dwellSampleCount` | Integer | Yes | 0. Number of completed visits attributed to this window. |
| `dwellSumSeconds` | Integer | Yes | 0. Sum of completed visit durations, in whole seconds. |
| `dwellMaxSeconds` | Integer | Yes | 0. Longest completed visit, in whole seconds. |
| `dwellHistogram` | Array of 8 integers | Yes | Eight non-negative bucket counts, default all zero; their sum equals `dwellSampleCount`. |
| `presenceSampleCount` | Integer | Yes | 0. Tracks present in the area for a positive duration during this window. |
| `presenceSumSeconds` | Integer | Yes | 0. Total time in the area during this window, in whole track-seconds. |

All event metrics describe tracking events, not verified unique people or
vehicles. A tracking ID switch, eviction, or tracker reset can cause the same
physical object to be counted again. `passBy` is counted on first contact.
`stagnant` is the lingering event when a track reaches its threshold;
short absences below the disappear threshold do not restart its timer.
`appear` is first detection inside an area, while `entry` and `exit` describe
later transitions across a local-area boundary. For Global, `disappear` means
the track was lost from scene tracking; it does not prove physical exit.
The six event fields are JSON numbers rounded to at most two decimal places.
Each event is counted once per tracking ID while its history is retained.
`entry` and `exit` apply only to local areas. A local-area `disappear` can be
recorded when a track leaves that area but remains visible elsewhere. The
event is assigned to the observation where its threshold is reached. Closing
a visit because of a source interruption or monitoring stop does not create a
`disappear` event.

The configured lingering and disappearance thresholds are not included in the
payload. A threshold change can affect `stagnant`, `disappear`, and when a
completed dwell is attributed; consumers cannot recover those settings from
these measurements.

A dwell visit is recorded once, when absence confirms that the visit ended.
Its duration excludes the confirmation wait. An unfinished visit is not
counted if monitoring stops, pauses, loses its source, or encounters a clock
jump; changing or resetting areas also discards open visits. Presence is
different: it records each track's positive time inside the area during each
observation window, rounded to whole seconds. A continuing track contributes
again in later windows, so presence samples are not unique tracks over a
longer period. For example, a 10-minute visit may contribute 300 seconds of
presence to each of two windows, while its completed dwell is one 600-second
visit in the window where its end is confirmed.
A returning track may contribute another completed dwell sample without
another `disappear` event.
If a visit spans midnight, its completed dwell is attributed to the business
date on which it finishes.

Occupancy counts tracks in the area at each processed-frame sample. Its mean is
frame-weighted, not time-weighted; changes in frame rate can affect comparisons.
Occupancy is not a count of unique arrivals or a traffic rate.
`occupancyLast` is the latest valid sample, and zero means no occupancy only
when `occupancySampleCount` is positive.

Dwell histogram buckets are indexed from zero. Each lower boundary is
inclusive and each upper boundary exclusive:

| Index | Duration |
|---:|---|
| 0 | Less than 5 seconds |
| 1 | 5 to less than 15 seconds |
| 2 | 15 to less than 60 seconds |
| 3 | 60 to less than 300 seconds |
| 4 | 300 to less than 600 seconds |
| 5 | 600 to less than 1,800 seconds |
| 6 | 1,800 to less than 3,600 seconds |
| 7 | 3,600 seconds or longer |

## 5. Aggregation

Aggregate observations only when they have the same `target` and compatible
time periods. Never combine `people` and `vehicle` observations. Combine area
metrics only when `areaId` refers to the same configured area; `areaName` is
descriptive and does not prove that an area with a reused ID is unchanged.
Do not treat an area missing from an observation as an observed zero. Likewise,
a missing observation is not a zero-count interval.

Sum these source fields across contributing observations:

- Observation: `confidenceSum`, `confidenceSampleCount`, `coveredSeconds`,
  `frameCount`.
- Area events: `passBy`, `stagnant`, `entry`, `exit`, `appear`, `disappear`.
- Occupancy: `occupancySampleCount`, `occupancySum`, `occupancySumSquares`.
- Dwell: `dwellSampleCount`, `dwellSumSeconds`, and each corresponding
  `dwellHistogram` bucket.
- Presence: `presenceSampleCount`, `presenceSumSeconds`.

For `occupancyMax` and `dwellMaxSeconds`, keep the maximum contributing value.
For `occupancyLast`, keep the value from the latest child with a valid
occupancy sample. Recalculate derived metrics from their aggregated source
fields; do not average child means or ratios.

| Derived value | Formula |
|---|---|
| Confidence ratio | `confidenceSum / confidenceSampleCount` |
| Coverage ratio | `coveredSeconds / expectedSeconds` |
| Occupancy mean | `occupancySum / occupancySampleCount` |
| Occupancy variance | `occupancySumSquares / occupancySampleCount - occupancyMean²` |
| Dwell mean seconds | `dwellSumSeconds / dwellSampleCount` |
| Presence mean seconds | `presenceSumSeconds / presenceSampleCount` |
| Time-weighted occupancy estimate | `presenceSumSeconds / coveredSeconds`, if the area was monitored throughout the valid intervals |

The confidence ratio, coverage ratio, means, and variance are zero when their
denominator is zero. The time-weighted occupancy estimate is unavailable when
`coveredSeconds` is zero. Clamp a negative occupancy variance to zero to
account for numeric rounding. The time-weighted estimate is derived, not a
serialized field, and differs from the frame-weighted occupancy mean.
`expectedSeconds` is derived for the aggregate period, not summed from child
ratios or durations: 300 for five minutes, 3,600 for an hour, 86,400 for a
day, and the calendar duration for a month or year (including leap years).
Calendar durations use UTC arithmetic and do not change for daylight-saving
transitions.

These are actual recorded values: do not adjust event counts for coverage.
Coverage-based count estimates are derived separately and are not serialized.
Missing windows must not be synthesized as zero-count observations.

## 6. Time and Identity

`year`, `month`, `day`, `hour`, and `minute` use the monitored location's
business-local wall clock, not UTC. Five-minute observations start at minutes
0, 5, 10, …, 55. The payload has no UTC timestamp or time-zone offset, so the
absolute instant cannot be reconstructed reliably.

The public observation identity is the combination of `deviceId`, `target`,
`granularity`, and the business date/time fields. Use this key for idempotent
ingestion: records with the same key are duplicates, and first-saved-wins.
Different targets or granularities are distinct observations. No separate
observation ID is serialized.

During daylight-saving fall-back, two windows with the same `deviceId`,
`target`, `granularity`, and business-local `year`, `month`, `day`, `hour`, and
`minute` have the same identity; the second occurrence cannot be distinguished
and is discarded under first-saved-wins.
Spring-forward slots have no observations. Device clock or time-zone changes
can also create gaps or repeated slots.

## 7. Data Quality

`coveredSeconds` measures time with valid detection data; use the derived
coverage ratio to assess completeness. Partial coverage says nothing about
traffic during unobserved intervals. Missing observations are unknown, not
zero traffic.

`confidenceSum` and `confidenceSampleCount` describe tracked-object confidence,
not the number of unique objects or proof that all objects were detected.
High confidence does not guarantee counting accuracy, and high coverage does
not guarantee detection accuracy. `frameCount` alone does not establish
completeness; interpret it alongside coverage. Stored event counts are actual
recorded events, not coverage-adjusted estimates.

## 8. Schema Compatibility

Validate `schema` before processing a request; reject unsupported versions
rather than interpreting them as this format. For Schema 2, require every
field marked “Yes” in the `Always Emitted` tables and validate its JSON type,
enumeration, and documented range. Reject missing required fields and invalid
values. `projectId`, `assignId`, and `isWeekend` may be omitted; if present,
they must have their documented types. Decoder defaults do not permit a
server to accept fields that the writer always emits.

Ignore unknown additional fields within a supported version. The defaults in
the field tables describe compatible readers, not server-side request
validation. This public request schema is independent of any local-storage
schema or migration version.
