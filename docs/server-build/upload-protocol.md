# Upload protocol and observation model

## HTTP exchange

Configure **Your Own Server** in Piyuo Counter and enter the full **Server URL**, including the endpoint path. The current app performs `POST Uri.parse(url)` against that URL. The URL validator trims input when checking it, requires a hostname and an `http` or `https` scheme, and performs no network probe. The app does not append a path, project ID, device ID, or query parameters. Use the reference route `POST /api/upload`. For a phone, use the computer's reachable LAN address and port, or a reachable HTTPS endpoint. `localhost` on the phone refers to the phone. Copy the actual configured URL from the reference server's Overview, and call out LAN reachability and firewall requirements. Use HTTPS for public traffic and bearer credentials.

To verify a real device, save the URL, start monitoring, let a five-minute window close, and wait for the scheduled upload or trigger the app's Upload Now action. Check the accepted receipt and sample slot in the Overview and Dashboard. Saving a syntactically valid URL in the app does not confirm reachability.

The app sends raw UTF-8 JSON bytes with `Content-Type: application/json`, without request compression or a custom idempotency header. A nonempty configured token produces `Authorization: Bearer <token>`. An empty token omits the header. There is no required `Accept` header or separate challenge, handshake, or login protocol. Personal Custom onboarding saves an empty token. A user can add a token later in settings. Business modes can carry tokens from invitation configuration. Personal Piyuo Cloud has its own generated URL and token policy. Its URL is unrelated to the custom server. Mobile uploads need no browser CORS handling. Restrict any browser CORS policy to an explicit use case.

The body is versioned by integer `schema: 2`. The response envelope uses a separate `v: 1`. The client accepts all 2xx statuses at the transport boundary, then reads the trimmed body as follows:

| Response | Client result |
|---|---|
| HTTP 2xx and a decodable object with boolean `ok` and decodable numeric `v` | Uses `ok`, including explicit `false`. A known enum name may be provided as `errorCode`. The `error` field is an optional string. |
| HTTP 2xx with empty, non-JSON, scalar, array, unwrapped object, or an envelope it cannot decode | Treated as success. A parseable object can be interpreted as server configuration. A bare `{"ok":false}` without `v` also succeeds. |
| HTTP outside 2xx | Treated as `httpErrorStatus` with generic `http_non_success`. The app ignores the response body on this path. |
| Transport exception | Wrapped as failure, usually with generic `transport_exception` and classified code. There is no status-dependent retry or `Retry-After` handling. |

A successful response can optionally carry `data` with `detection`, `detectionParams`, `deliveryConfig` (including `intervalMin`), or legacy `config` with `uploadIntervalSec` and `detectionParams`. The app can also interpret those fields from unwrapped 2xx objects. ResponseWorker applies recognized changes after success and before queue completion. A reference receiver should always return `data: null`. Do not include configuration in responses. The client checks for presence of `v` and decodability, without negotiating or enforcing an exact response version. Emit version 1 consistently.

### Complete request and responses

The following request file is byte-ready synthetic JSON serialized by Dart. The fixture sender's business clock is independent of the server timezone. Use the command with a running local Next.js server from the handoff directory. For a bearer-enabled configuration, add `-H "Authorization: Bearer $PIYUO_UPLOAD_TOKEN"` using a locally provisioned token. [Single observation request](fixtures/normal.upload.json) · [Complete 288-slot day](fixtures/complete-day.upload.json)

```sh
curl -i http://localhost:3000/api/upload \
  -H 'Content-Type: application/json' \
  --data-binary @fixtures/normal.upload.json
```

```http
HTTP/1.1 200 OK
Content-Type: application/json

{"v":1,"ok":true,"data":null}
```

```http
HTTP/1.1 400 Bad Request
Content-Type: application/json

{"v":1,"ok":false,"error":"Invalid payload","data":null}
```

Return `400` for malformed JSON, unsupported schema versions, invalid fields, and mixed dates. Use `415` for an unsupported media type or content encoding, `413` for the request byte cap, `401` for missing or invalid credentials on a protected route, `429` for rate limits, and `503` for temporary storage unavailability or quota exhaustion. These are reference-server choices. Return a bounded error description for integrators. Never report partial persistence as success. Return `200` for a valid retry containing only previously saved slots, after confirming the existing committed data. HTTP-level examples and expected interpretations are in [protocol cases](fixtures/protocol.json).

### Batching, scheduling and retry

- The observation notifier emits finalized aligned windows. The app shell independently attempts local analytics persistence, insight refresh, and queue insertion. Queue rows contain the serialized observation and enqueue/upload timestamps. The sender does not read a complete `DaySummary` to upload. Requests contain incremental finalized five-minute observations and can contain gaps, partial coverage, both targets, or an intentionally repeated historical observation. A completed window can have partial coverage. Stopping monitoring discards the open window. Previously finalized windows remain eligible for delivery.
- Each attempt resolves the current server, saved device ID, and runtime bearer token. Each fetch reads at most 1,008 pending rows by enqueue timestamp ascending. Within that fetch, groups are sent by business date ascending, one date per request, preserving row order inside a date. Later pages or retry runs can contain earlier business timestamps. Direct sends split the user's selected observations by date, preserve input order within each date, and chunk each group at 1,008. The server must derive date and order from the fields.
- Default cadence is 60 wall-clock minutes. The scheduler calculates the next strict cadence multiple in local minutes since midnight and adds the stable initial device jitter, 0–180 seconds inclusive. It rolls over to the next local date when necessary. Monitoring starts the periodic scheduler and teardown stops it. Cadence is resolved dynamically, and each scheduled run settles before the next timer is scheduled. The scheduled tick guard is not a global mutex against direct sends or all manual invocations. There is no explicit per-request timeout in the current transport. Platform/network clients can still time out.
- The worker marks a date group uploaded only after accepted success and response processing. It stops a drain on the first failed group. The failed and unsent rows stay pending for a later run, while previously acknowledged groups stay uploaded. A crash, connection drop after server commit, or local queue-update failure can repeat a group. A later configured server can receive pending rows because the queue rows do not bind a destination. There is no per-observation acknowledgment or retransmission negotiation.
- Each queue run first prunes observation rows by **enqueue** time and upload logs by attempt time, using a seven-day cutoff, including previously uploaded rows. Failed rows may expire without delivery. Normal runs do not resend uploaded rows. The app’s resend UI can explicitly resend selected existing queue rows, including previously uploaded rows, via a one-shot request sequence. The direct path does not persist new retry rows or change their queue state. A failed resend requires another action. Do not assume all local historical observations can be uploaded directly from the UI. Historic local analytics and the queue are separate.

### Identity and metadata

`deviceId` is a UUID v4 generated and saved when app state has no device ID, including after a data reset. It identifies that installation state. It is neither a hardware identity nor proof of sender authorization. `projectId` and `assignId` are sent in both business modes when present and omitted in personal mode. They are metadata and are not stable identity components for deduplication. The app stores project and assignment display names locally. The envelope includes neither name. It also omits location, timezone, app version, camera status, user name, and network status. Area names are recorded strings, not a verified device name.

## Serialized models

[JSON Schema draft 2020-12](payload-schema-v2.json) is the copy of the Counter repository's public structural schema. [TypeScript types and Zod rules](contract.ts) add ingestion refinements for real dates, one date per envelope, one Global area and unique area IDs, dwell bucket totals, safe integers, and four-digit positive calendar dates. Check current canonical UUIDs with the separate ingress path policy. These are server validation choices where the writer relies on typed models and ingestion-compatible data. Unknown properties can be ignored at every level. The Zod objects project supported fields. Keep supported data and ignore unknown values, even if their names resemble derived fields. Required fields cannot be absent or null. Optional fields may be absent but cannot be explicit null. Dart reader fallbacks are listed for compatibility investigation. Reject missing writer fields at the upload boundary.

| Envelope field | Type and presence | Meaning and validation |
|---|---|---|
| `schema` | integer, required | Exactly 2. Validate before dispatching to a versioned reader |
| `deviceId` | string, required | Installation identifier. See ingress policy |
| `projectId`, `assignId` | strings, optional | Business metadata with no protocol default. Limit length under server policy |
| `observations` | array, required | At most 1,008, one business date for non-empty requests. Current writer skips empty uploads. Return a no-op 200 without creating a file when accepting a valid empty envelope. |

| Observation field | Type and Dart reader fallback | Unit, meaning and rollup |
|---|---|---|
| `target` | required enum `people` or `vehicle`, no default | Captured detection category. Filter and aggregate separately. |
| `granularity` | required `minutes5` on wire, Dart missing/null fallback `minutes5` | Window size. Derived observations can be `hour`, `day`, `month`, or `year`. |
| `year`, `month`, `day` | required integers, no default | Gregorian business date. Validate month 1–12 and calendar day. Roll up using shared date fields. |
| `hour`, `minute` | required integers, no default | Window starts, hour 0–23 and minute 0–55 divisible by 5. Internal aggregates use sentinels. |
| `confidenceSum` | required finite nonnegative number, fallback 0 | Sum of tracked-object confidence ratios, each 0–1. Add across children. |
| `confidenceSampleCount` | required nonnegative integer, fallback 0 | Number of samples in the confidence sum, not unique targets. Add. |
| `coveredSeconds` | required integer, fallback 0 | Seconds with valid detection data, 0–300 in a raw slot. Add actual seconds. |
| `areas` | required array, no default | Activity by area. Require Global ID 0 and unique area IDs within an observation. Merge by area identity. |
| `frameCount` | required nonnegative integer, no default | Processed frames in the window. Add. |
| `isWeekend` | optional boolean, Dart null means derive | Explicit category override. When omitted derive from business date (Saturday/Sunday). Profile generation preserves the class. Ordinary rollups do not sum overrides. |

Each area is an object with every field in the following table emitted and required, all non-null. Every numeric field is finite and nonnegative. Metrics default to 0 on absent/null input to the Dart model, except the histogram defaults to eight zeros. ID and name have no reader default. Event counters and `confidenceSum` are written rounded to two decimals and may serialize as integer JSON numbers. A compatible reader accepts numeric doubles. Do not use an exact floating-point `multipleOf: 0.01` test. The JavaScript ingestion contract bounds integer inputs to safe integers. Check numeric safety when adding stored inputs as well.

| Area field | Type | Unit, meaning and rollup |
|---|---|---|
| `areaId` | integer | 0 is the global scene, positive IDs are custom. Group by ID within device and target, using known configuration context if available. |
| `areaName` | string | Name recorded for the slot. Aggregate keeps the first name in chronological source order. An ID/name cannot prove configuration continuity. |
| `passBy` | number | First contact with area by a tracked object. Sum events. |
| `stagnant` | number | Track reaches configured lingering threshold in area. Sum events. Brief absences below the disappearance threshold do not restart the timer. |
| `entry`, `exit` | numbers | Track initially outside then first inside, or initially inside then first outside, respectively. Custom areas only. Global always reports zero. Sum events. |
| `appear` | number | First detected with track center inside the area. Sum events. |
| `disappear` | number | Last seen inside then absent for the configured threshold. Sum events. May be a local-area departure while tracking continues elsewhere. For Global this is a lost track, with physical exit unconfirmed. |
| `occupancySampleCount` | integer | Count of processed-frame occupancy samples, normally equals `frameCount`. Sum. |
| `occupancySum`, `occupancySumSquares` | integers | Sum of object counts and sum of squared counts sampled per frame. Sum independently. |
| `occupancyMax` | integer | Maximum objects simultaneously sampled. Calendar rollup uses children with samples, otherwise zero. |
| `occupancyLast` | integer | Most recent valid instantaneous sample. Rollup takes latest child with a sample. Fallback zero. A sampled zero differs from no sample. |
| `dwellSampleCount` | integer | Finished visits confirmed in this window. Sum. |
| `dwellSumSeconds` | integer | Sum of completed visit durations in whole seconds, rounded per visit. Sum. |
| `dwellMaxSeconds` | integer | Longest completed visit in whole seconds. Maximum. |
| `dwellHistogram` | array of exactly eight nonnegative integers | Visit counts per bucket. Sum element-wise and require bucket total to equal `dwellSampleCount`. |
| `presenceSampleCount` | integer | Tracks with positive in-window presence duration. Sum across windows with possible repeated tracks. |
| `presenceSumSeconds` | integer | Whole track-seconds present in the area within the window. Sum. |

Dwell bucket boundaries in seconds are `[0,5)`, `[5,15)`, `[15,60)`, `[60,300)`, `[300,600)`, `[600,1800)`, `[1800,3600)`, and `[3600,∞)`. A dwell visit excludes the disappearance-confirmation wait and contributes once at confirmation, even if it began in an earlier window or before midnight. An interruption, pause, clock jump, stop or area reset discards an open visit without manufacturing a dwell sample or disappearance. A returning track can contribute another completed dwell sample without a second disappearance. Presence accumulates a continuing track separately in each window. These metrics represent tracker events, not verified unique people or vehicles. Track resets, eviction and ID switches can recount the same physical object. Lingering/disappearance thresholds, tracking IDs, and raw detector results are unavailable on the wire.

No computed observation ID, date string, timestamp, `expectedSeconds`, `confidenceRatio`, `coverageRatio`, occupancy mean/variance, or dwell/presence means are serialized. No frames, images, audio or embeddings are serialized. Model getters and UI calculations are in [Analytics](analytics.md).

## Time and identity

Use the tuple `(deviceId, target, granularity, year, month, day, hour, minute)`. In a daily device file, the same identity reduces to `target + granularity + slot minute`. A repeated tuple retains the first committed payload, even if the new payload differs. The two detection targets in the same slot are different observations. Retries do not need a separate request ID. Do not depend on Dart's internal numeric ID composition.

A slot represents a business-local wall-clock interval with an inclusive start and exclusive end, `[slot, slot + 5 minutes)`. `09:55` is in `[09:00,10:00)`, `10:00` is not. `23:55` is the last slot of the stated date, ending at `24:00` and `00:00` belongs to the next date. Store and sort the original date components and minute-of-day. Use UTC-based Gregorian calendar arithmetic only as a timezone-independent civil calculator, never to interpret a slot as an instant. Avoid implicit JS date parsing, local getters, or timezone conversion of strings showing wall time. Validate leap-day/month boundaries before formatting paths. For weekday derivation use UTC getters on civil date components (use `setUTCFullYear` to handle low years).

There is no UTC time, timezone, fold flag or offset to recover from the payload. At fall-back, the second occurrence of the same target/date/slot has the same identity and first saved wins. Spring-forward slots may be absent. Clock changes can produce similar gaps or repeated slots. For ranges and comparisons index each day independently. A rolling hour never crosses midnight in the current app. An unobserved slot is unknown. A slot with valid coverage and zero events is a real zero. The model considers a present zero-coverage slot missing for coverage purposes. Retain the original record for inspection.

Derived durations are 300 s (five-minute), 3,600 s (hour), 86,400 s (day), and the Gregorian month/year duration computed in UTC (including leap years). DST changes do not modify these nominal durations. The aggregate date components are `minute=-1` for an hour, `hour=minute=-1` for a day, additionally `day=-1` for a month, and additionally `month=-1` for a year. The in-memory recent-hour rollup is a special case stamped at its latest slot and never a wire payload or calendar-hour rollup. Test 2024-02-29 versus 2026-02-29, 2100-02-29 versus 2000-02-29, 23:55/00:00, both repeated fall-back slots and spring-forward gaps, and filter equality at both range boundaries.

## Local history evidence

The app uses SQLite plus Drift. Its `DayFile` key is business date and target. Stored columns include date components, target, created/updated UTC epoch milliseconds, storage schema version 1, and a gzip-compressed UTF-8 JSON `DaySummary`. The JSON contains `target, year, month, day, fiveMinuteObservations, hourlyTotals, dailyTotal`. The three measurement properties contain the same model as above, with derived-granularity sentinels for rollups. The app adds a slot transactionally, sorts, rebuilds summaries, and preserves the first saved slot. It rejects an unreadable existing day on writes. Month and year caches persist similar gzip summaries with `weekdayFiveMinuteObservation` and `weekendFiveMinuteObservation`, monthly/hourly/daily totals as applicable. They are derived from available days/months. Closed periods can be cached and current ones are computed from sources. The queue uses separate SQLite rows with serialized observation JSON, timestamps, and a queue serialization version. None of these SQLite structures, local cache artifacts, or gzip blobs are sent as the HTTP request.

### Source references

- `packages/core_domain/lib/model/{observation,area_activity,day_summary,month_summary,year_summary,observation_granularity,observation_series}.dart` and generated JSON serializers, plus `utils/round_double.dart`
- `packages/core_domain/lib/telemetry/{upload_worker,response_worker}.dart` and `telemetry/models/{telemetry_response,telemetry_response.g,upload_session}.dart`
- `packages/core_runtime/lib/telemetry/{http_telemetry_transport,native_telemetry_service,drift_telemetry_queue}.dart` and `services/{http_url_validator_service,flutter_vision_notifier}.dart`
- `apps/counter_app/lib/{main.dart,app_shell/app_shell.dart,onboarding/personal_custom_screen.dart,control_panel/custom_server_screen.dart,control_panel/widgets/payloads_screen_helper.dart}`
- `packages/core_domain/lib/state/{models/data_server.dart,models/upload_config.dart,providers/app_notifier.dart,providers/app_runtime_notifier.dart}`
- `packages/core_runtime/lib/{analytics/analytics_notifier.dart,database/day_file.dart,observation/observation_scheduler.dart,observation/observation_notifier.dart,observation/observation_aggregator.dart,observation/area_tracker.dart}`
- `packages/core_domain/test/{model/observation_test.dart,telemetry/upload_worker_test.dart}` and `packages/core_runtime/test/{analytics/analytics_notifier_test.dart,counting/observation_scheduler_dst_test.dart,counting/area_tracker_test.dart,counting/observation_aggregator_test.dart,telemetry/http_telemetry_transport_test.dart,telemetry/drift_telemetry_queue_test.dart,telemetry/native_telemetry_service_test.dart,telemetry/native_telemetry_service_integration_test.dart}`
