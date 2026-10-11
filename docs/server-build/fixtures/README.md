# Cross-language compatibility fixtures

The inputs are synthetic. The Flutter generator writes portable JSON from commit `fc038ef9abfbef0585017683f7d322b6d6368ae6`. It calls production Dart serialization, DaySummary/rollup builders, metrics, insight snapshot, range and fill functions, detail row helper, and HTTP transport with an in-memory HTTP client. Generated expectations are implementation oracles for those functions. Filesystem and status code policy are separately identified as reference-server decisions.

| Fixture | Input and expected assertions |
|---|---|
| [normal.upload.json](normal.upload.json) | Complete HTTP request body from the model writer. Schema 2, one People observation, scene and custom area, weighted metric sources. |
| [compatibility.json](compatibility.json) | For each `analytics[]` case, feed `observations` to the selected area functions. Compare `expectedSummary` to calendar rollups and compare `expectedMetricsByArea[id]` dashboard, subtotal, observed seconds and detail rows. `detailRows` follows input order with one metric map per uploaded row. A zero-sample dashboard maximum of 0 and a null detail-row maximum are both intentional. |
| [complete-day.upload.json](complete-day.upload.json) / [complete-day.expected.json](complete-day.expected.json) | 288 five-minute slots, 24 hourly rollups, nominal day coverage 1. Coverage equals 86,400 seconds. One recorded event per slot gives 288 recorded pass-bys and 12/hr. |
| [business-time.json](business-time.json) | Window alignment using Dart's actual scheduler in Los Angeles. Fall-back uploads of two distinct instants have the same business-local 01:30 key and only the first survives. Spring-forward has observations in hours 01 and 03, an absent hour 02, and a nominal day of 86,400 seconds. The request rows intentionally convey no offset. |
| [protocol.json](protocol.json) | Body/status pairs with actual Dart `clientOk`, `clientErrorCode`, and `clientError` results. These explain what the receiver must emit or avoid. Tests for the receiver should assert statuses and envelopes separately, especially using a non-2xx on failure. |

In `compatibility.json`:

- **Analytics** includes a normal observation, a sparse partially covered hour (09:00, 09:05, 09:55), observed zero counts, stored zero coverage, positive coverage with no samples, no observations, an absent custom area, a custom area missing in parts of the hour, and a separate same-slot Vehicle observation. The sparse scene case has 6.25 observed pass-by events in 750 observed seconds, 30/hr, dwell mean 75 s from four visits, and occupancy mean 1.3 from ten frames. It distinguishes averaging child means from weighting actual samples. See `dashboard_metric_calculator.dart`, `observation_rollup.dart` and `dashboard_utils.dart`.
- **Ranges** uses exact include/exclude boundaries, a filled 12-slot 09:00 hour where 0 covered seconds in an unobserved row is a display placeholder, a recent-hour sample at minute 547, and a 23:55 slot that cannot enter the earlier hour. Compare the recent total's special timestamp as well as its metrics. See `observation_series_helpers.dart` and `observation_rollup.dart`.
- **Comparison** compares the 09:00 bar/day windows against a prior date. Elements of `expectedPassBySeries` are `[minuteOfDay, primaryValue, comparisonValue]`. The fixture's explicit completed-hour limit excludes the late primary slot. `expectedHour9Change` is a fraction, not a formatted percentage. Profile inputs include two weekdays and one weekend in June and one weekday in May. Check expected June profiles and the annual profile averaged equally over months, plus the separate calendar totals. See `dashboard_snapshot.dart` and `summary_builder.dart`.
- **Ingest** supplies four requests in arrival order. Assert inserted counts `[2,3,1,0]`, first-wins on one conflicting duplicate and a repeat, separate same-slot targets, a date boundary, and final daily files sorted People then Vehicle and by slot. The expected contents are generated using Dart DaySummary first-saved semantics. The write/receipt behavior is the server design. Assert `rejectedMixedDate` returns 400 and writes nothing. Keep response-loss retries and filesystem I/O assertions in server integration tests.
- The generator also asserts Dart's direct rollup rejects duplicate, mixed-date, and mixed-target inputs. TypeScript rollups should reject those shapes after reading data, while upload merge should accept and deduplicate repeated slots.

Compare object fields, array order and nulls strictly. Compare calculated floating-point values with a tolerance such as absolute error `1e-9` for these fixtures. A serialized rollup in an expected fixture uses the Dart writer's precision. Use full doubles in analytics and apply display rounding after the calculation. For validation tests, mutate a known-good request to cover invalid types, unknown extra fields, missing required fields, `null` optionals, schema 1, nonmultiples of five, month/leap-year boundaries, duplicate area IDs, absent Global, nonzero Global entry/exit, wrong histogram size/sum, a UUID/path validation failure, mixed dates and the 1,008-observation limit.

To regenerate only in the evidence checkout, run the [generator](generate_fixtures_test.dart) from `apps/counter_app`:

```sh
TZ=America/Los_Angeles flutter test ../../docs/server-build/fixtures/generate_fixtures_test.dart --reporter expanded
```

The future TypeScript suite consumes the JSON files directly with Vitest. Do not bundle the Dart generator as an npm or runtime dependency. If fixtures become UI sample data, load copies of the immutable request bodies or the supported observations. Do not use expected metrics as dashboard inputs.
