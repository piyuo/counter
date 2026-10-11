# Technical Build Guide for Piyuo Counter Server

Build the independent `piyuo-counter-server` repository as an npm-managed Next.js App Router application with Node.js LTS, TypeScript, React, Tailwind CSS, Recharts, Zod, Vitest, and a persistent writable filesystem. The Product & Architecture Plan supplied for this handoff defines the product and visual direction. This guide defines the protocol, storage contract, analytics, and implementation order.

The Flutter evidence is pinned to commit `fc038ef9abfbef0585017683f7d322b6d6368ae6` of the Piyuo Counter repository. Source paths throughout the guide are verification references. The server implementation and its Vitest suite can run from this package and the product plan without the Flutter checkout. Copy this directory into the new repository. Keep the JSON and TypeScript contract references with the docs and copy the portable JSON fixtures into `tests/fixtures`.

| Read in this order | Use it for |
|---|---|
| [Upload protocol and observation model](upload-protocol.md) | Endpoint, HTTP behavior, data fields, versioning, time, local storage evidence |
| [TypeScript types and Zod schemas](contract.ts) and [JSON Schema](payload-schema-v2.json) | Runtime request validation and the API Docs schema download |
| [Filesystem and operating policy](filesystem.md) | Daily files, concurrency, crash recovery, limits, privacy |
| [Analytics and presentation](analytics.md) | Metrics, rollups, comparisons, labels, page mapping |
| [Dart compatibility fixtures](fixtures/README.md) | Portable datasets, expected results, generation and acceptance tests |

## Implementation order

1. Scaffold a single App Router application. Add the Overview, Dashboard, and API Docs routes and the shared GitHub link. Configure `DATA_DIR=./data` and `DEMO_MODE=false` in `.env.example`, give `DATA_DIR` the working-directory default in code, and ignore real data and credentials in Git. Use mutually compatible stable package versions. Keep Node's filesystem and request handling on the server. Confirm that `npm install`, `npm run dev`, `npm run build`, and `npm start` work without a cloud account.
2. Implement the upload schema and pure identity helpers. Test valid payloads and unsupported versions, unknown fields, null optional fields, boundary dates, invalid types and histograms, same-date enforcement, and empty upload handling. Keep wire inputs distinct from derived dashboard view models.
3. Implement filesystem read, merge, listing, and atomic commit. Implement the single POST route, stream byte limits, and return success after commit. Use a temporary `DATA_DIR` in integration tests. Exercise a retry after response loss, conflicting duplicate values, concurrent requests, disk/write failure, restart, and retention. Test against a real Counter client before presenting this as a live integration.
4. Port the pure metric and rollup functions and load the fixture expectations in Vitest. Use the same fixtures to verify observations, hourly series, missing data, comparisons, and SQL-independent filesystem behavior. Compute from the original five-minute source rows. Materialized summaries are unnecessary.
5. Implement the page mapping and explicitly labeled sample mode. Send serializable chart view models to Recharts. Add the API Docs page, observation disclosure, and raw JSON inspection for authorized data. Verify empty and observed-zero states separately.
6. Apply the demo policy and measure actual representative payload sizes and storage growth. Test read-time expiry, quotas under concurrent uploads, metadata projection, and sample data isolation. Publish README content including the project and demo links once known, screenshots, quick start, API, storage, analytics, config, security, development, generic deployment requirements, and the approved license.

## Modules and data flow

```text
app/page.tsx                        Overview and connection status
app/dashboard/page.tsx              Device, target, area, date and metric selection
app/dashboard/observations/page.tsx Hour and five-minute disclosure, raw JSON with access checks
app/documentation/page.tsx           Shared Markdown protocol and examples
app/api/upload/route.ts              POST, request limits, validation and acknowledgment
lib/observations/types.ts            Wire and derived measurement types
lib/observations/validation.ts       Zod, cross-field rules and safe input projection
lib/storage/filesystem.ts            Open, merge, commit, list and prune daily files
lib/analytics/aggregation.ts         Calendar and profile rollups
lib/analytics/metrics.ts             Aggregate and explain metrics
lib/insights/dashboard.ts            Selection, same-window comparison and chart view models
components/charts/                  Client-only interactive Recharts components
tests/fixtures/                     Generated Dart expectations and HTTP cases
```

Request → bounded UTF-8 JSON parse → Zod and cross-field validation → serialized filesystem merge → durable acknowledgment. Page request → validated query selection → original observations → pure analytics → view model → HTML/chart. Keep `node:fs/promises`, secrets, demo policy, and data access in server-only modules. Select the Node runtime for the upload route and filesystem pages. Server Components should call the read and analytics functions directly. Use URL search parameters and navigation for changes in selection. Use request-time rendering or explicit revalidation after accepted uploads so stale lists and analytics do not survive a refresh. Keep the GitHub hostname and copied upload origin configured or verified against trusted deployment settings rather than blindly trusting a forwarded Host header. [Next.js Route Handlers](https://nextjs.org/docs/app/getting-started/route-handlers) · [Next.js Server and Client Components](https://nextjs.org/docs/app/getting-started/server-and-client-components)

Use one writing process per `DATA_DIR`. Use the same standard Node build and filesystem behavior in local, private, and public environments. The repository needs no additional service or hosting-specific configuration.

## Source disagreements and decisions to confirm

| Topic | Source finding and recommended decision |
|---|---|
| Upload path | The app uses the configured full URL. Adopt `/api/upload` for this reference server. Confirm the final public origin and GitHub links before publication. |
| Protocol versions | Historical `docs/payload-*-v1.json` and `packages/core_domain/lib/telemetry/upload.json` use obsolete shapes. Use request schema 2 and response envelope version 1. SQLite migration version, local observation storage version, and queue row version are independent. |
| Success and failure | Non-2xx reliably fails. Almost any 2xx body is treated as success. Always wait for persistence and use a non-2xx status for failure. |
| Timeout, metadata and retention | Stale source comments mention a 30-second timeout and appending business IDs to custom URLs. The transport applies no explicit deadline and IDs are JSON fields. The seven-day client retention is for queue and upload logs, while local analytics is independent. |
| Day total and presence | The `DaySummary.dailyTotal` comment says hourly totals feed daily totals, while `SummaryBuilder` uses raw five-minute rows. Active metrics use frame-weighted occupancy and completed-visit dwell. Presence fields support disclosure, while the optional time-weighted estimate in the payload guide is outside the app dashboard. |
| Dwell details and equation | Some mobile grand-total paths feed dwell **minutes** to a **seconds** formatter and render the event-rate equation for non-rate metrics. Preserve the verified Dart core and per-slot calculations in seconds and show the equation appropriate to each metric. |
| Coverage and area history | The Dart rate denominator is observation-level coverage, even when a requested area is missing from some inputs. An area's configuration history and coverage are unavailable. Show the disclosure and confirm product expectations before offering area-specific coverage or combining a reused ID across known configuration changes. |
| Wall clock and “Today” | Wire data lacks a timezone. Default to the most recent uploaded business date and show its date. Enable relative “Today” only with an explicit server-managed business timezone. Preserve historical comparisons relative to the selected business date. |
| Demo access | Confirm the published demo decision for anonymous uploads versus app-compatible optional bearer credentials. Proposed limits and public projections are in the filesystem guide. Device UUIDs and free-text metadata must stay out of public raw exports. |
| Product choices | MIT remains subject to approval. Exact origin, launch limits, private access policy and public demo admission require owner confirmation. No real-device upload, production behavior, or TypeScript application has been validated by this documentation task. |
