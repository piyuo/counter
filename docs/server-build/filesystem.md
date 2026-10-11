# Filesystem persistence and public demo policy

## Daily files

Resolve `DATA_DIR` once at process startup. Default to `path.join(process.cwd(), 'data')` and create it on demand. Use a writable persistent volume owned by the service account. Keep it outside static/public directories. Use a single Node process as its writer, including when deployed behind a reverse proxy.

```text
DATA_DIR/
  041bfec6-8923-4b09-be5f-0fd11d3df7f5/
    2026/
      07/
        13.json
        14.json
```

One file holds both targets for a device and business date. Keep one stored original supported observation per identity, with no cached metrics. The file format is private to this reference server:

```ts
type DailyFile = {
  fileVersion: 1
  schema: 2
  deviceId: string
  businessDate: string          // YYYY-MM-DD from observations
  lastAcceptedAtUtc: string     // server receipt instant, ISO 8601 UTC
  publicAlias?: string          // random per device in demo mode, no physical path meaning
  records: Array<{
    observation: Observation    // full schema-supported object, not a rollup
    firstReceivedAtUtc: string   // server receipt instant for retention
    projectId?: string          // envelope metadata from the first receipt of this slot
    assignId?: string
  }>
}
```

Use server UTC instants only for operational receipts and retention. They cannot establish the absolute time when traffic was counted. A device list is a projection over retained files. Derive available targets, observation count and accepted receipt time from persisted file metadata, and display the newest receipt explicitly as a server timestamp. The freshest receipt can be a retry. It is not a sensor status. Compute observation period from civil start/end slots. Compute stored bytes with actual file lengths and state whether counts/bytes reflect retained data or all committed files until the next cleanup.

## Atomic merge

1. Validate and bound the complete request before changing files. After confirming schema 2, validate the lowercase canonical UUID v4 for the device directory and a canonical Gregorian date within years 0001–9999. Canonical formatting generates `YYYY/MM/DD.json`. Do not use any arbitrary payload string or URL parameter as a path. Call a common checked path resolver for reads, writes and cleanup. Reject wrong-shape UUID/date segments and paths escaping the resolved root. Verify that the root and existing directory chain are trusted real directories and that a final existing node is a regular file, not a symlink. Treat `DATA_DIR` as private to the writer, with no untrusted local writers. User strings like `areaName` are display data only. Do not use raw JSON content as HTML.
2. Enqueue the validated commit on a single process-wide promise chain or mutex. The critical section includes retention sweep, read/validate existing file, merge, quota reservation, and commit. Bound the number of pending commits. Return `429` when saturated. Keep the chain usable after rejection. One writer removes the need for distributed coordination, including when different devices compete for the last quota. If multiple instances or filesystems lacking the required rename behavior are needed, the reference operating assumptions must be revisited.
3. Read the existing final file or start a new empty document on `ENOENT` only. Validate format/version, device/date agreement and record shape. For invalid or corrupt existing files return a storage error, log an operational code, and preserve the file for recovery. Never replace unreadable data with an empty document.
4. Merge by `target/granularity/minuteOfDay` in this device/date file. Seed the map with all retained committed records. Walk incoming observations in their original order and insert only keys absent from the map. Repeats preserve the original object, first receipt, and original assignment metadata. Sort persisted records by target (`people` then `vehicle`) and minute-of-day ascending. Update `lastAcceptedAtUtc` on successful nonempty uploads including all-duplicate requests, so the Overview can show contact by receipt time. Cap it at the max of stored and new clock values if the process clock stepped backward. A valid empty request does not create a device or update metadata. For demo, inherit an existing retained file's alias for the device or allocate a random opaque alias while holding the lock.
5. Serialize to UTF-8, check the resulting byte length and the total post-replacement quota, and account for space needed to stage an entire replacement. Write a unique temp file in the **same** trusted directory with exclusive creation, mode `0600`, and sync/close the file handle. Rename it over the final filename on the same filesystem. Sync the parent directory where supported for stronger crash durability. Require support on hosts claiming power-loss durability, including for newly created parent directory entries. Keep old or new complete contents visible to readers via rename. Never truncate the final file in place. Return success after the full required commit. File APIs and durability semantics are platform dependent. [Node.js filesystem APIs](https://nodejs.org/api/fs.html)
6. Before rename, a failed write leaves the original final file untouched. Clean the orphan temp best-effort in a `finally`. After rename but before acknowledgment, commit may have succeeded, so let the app retry idempotently. Clean process-generated stale temp files at exclusive startup and ignore all temps in normal reads. A reader encountering concurrent expiry can treat a missing file as a missing day. Surface parsing or I/O failures separately from empty data. Diagnostics should contain sanitized operation/error codes and sizes, with neither raw uploaded payloads nor bearer tokens.

Test representative races using `Promise.all` against separate requests to the same date, including conflicting duplicates (the first **committed** wins), simultaneous quota-edge writes to different dates, and read during rename. Simulate a failed temp write/rename and a failed response after successful rename. Verify persistence after process restart and refusal to overwrite corrupt files. The [ingest fixture](fixtures/compatibility.json) defines repeated payloads, first-wins behavior and the midnight split.

## Private and public operation

A standard developer run has `DEMO_MODE=false`, no external service, and no default automatic retention requirement. For confidential uploads use a private deployment with HTTPS, file permissions and explicit read access. If adding write authentication, compare the app's existing Bearer header to an operator-provisioned token and return HTTP 401 for an absent or invalid token on protected instances. The public upload contract cannot rely on cookies, OAuth redirects, client certificates, custom API-key headers, or proof keyed to the device UUID. A shared bearer token controls admission and does not confer per-device identity. Protect private read access at the deployment boundary or with server-side authorization, separately from write authentication.

For the optional public `DEMO_MODE=true`, take the product plan's 7-day viewing retention and 100 MB committed-data limit as starting policy:

| Safeguard | Recommended behavior |
|---|---|
| Request body | Starting cap 2 MiB and 1,008 observations. A compact 288-slot synthetic day with one area is about 156 kB. More areas and longer names increase size. Enforce the cap while reading the request stream, including when Content-Length is missing or inaccurate. Reject oversized known lengths early, enforce a server read deadline, require uncompressed JSON with strict UTF-8, and reject malformed types or field shapes before entering the commit lock. Measure representative multi-area data before freezing the cap. |
| Field and work bounds | In demo start at 32 areas per observation, 128 UTF-8 bytes per area name and 256 bytes per optional ID. These are admission limits, not app wire constraints. Bound concurrent body reads and queued commits. Validate the UUID and calendar date before resolving storage. |
| Rate limits | Apply a small in-process rate limiter before body parsing, keyed by a trusted client address where the hosting boundary can supply it, plus a global limit. As an initial test configuration use burst 30 and refill 10 requests/minute per address, with a separate global cap and expiring bounded state. A seven-day retry drain can legitimately issue several back-to-back date requests. Avoid trusting arbitrary forwarded headers. Use a shared/global budget when there is no trusted per-client identity. Return 429 and optionally Retry-After for general clients. Counter waits for a later scheduled run. |
| Retention | Store first receipt per observation and make it expire when `now - firstReceivedAtUtc >= 7 days`. Receipt time avoids dependence on device clock and supports historical uploads. Filter expired records on every read. Prune on startup and during requests under the writer lock, rewriting survivors atomically and unlinking empty files. Clean up empty directories as needed. The demo may retain physical bytes while idle, but expired rows stay hidden. Replaying a retained slot does not refresh its lifetime. Once pruned, its identity is forgotten and a later accepted replay is considered new. Document this bounded deduplication horizon. |
| Disk budget | Use 100,000,000 bytes of committed daily files as the proposed 100 MB limit (make the unit explicit). Include receipts, names, and JSON structure. Sweep expired rows first and check `totalCommittedBytes - oldFileBytes + newFileBytes` inside the same mutex. Reject writes that cannot fit. Bound each final file and reserve filesystem headroom for one staged replacement. Ignore stale temps only after startup cleanup. Do not evict unexpired observations quietly to accept more. Monitor actual disk use. |
| Metadata and visibility | An upload contains an installation UUID, optional business project/assignment IDs, labels supplied by users, business-local time and activity patterns. These can identify a location or disclose operations even without tracking IDs. In public views use only opaque demo aliases and neutral area labels such as “Area 7” and “Entire Scene”. Omit untrusted names, project/assign IDs, original device IDs and any credentials from HTML, JSON downloads, logs and React props. Route demo reads through the alias mapping and the same projection. Expose full raw JSON only for sample data and an authorized private instance. Keep Piyuo's internal data in a separate private instance. |
| Consent | Show the product plan’s notice that uploaded observations may be visible, viewing retention is up to seven days, cleanup is periodic, and confidential business information must stay out of the demo. Confirm whether public anonymous writes are acceptable. Without a credential, an admitted sender can claim another known device ID. Privacy projections and limits reduce several risks but do not authenticate devices. Provide contact/deletion handling before launch. |

Run the same storage code in both modes. Do not copy bundled examples to `DATA_DIR`. Samples are an immutable read source selected explicitly and are independent of quota and cleanup. Node is the runtime for filesystem actions. No background worker is required.
