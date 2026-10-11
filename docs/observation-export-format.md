# Observation export format

**Schema version 1**

Files saved from **Settings → Export observations** contain the stored five-minute observations for the selected dates, inclusive. The dates and times in each observation use the monitored location's business-local clock.

## JSON

Read the integer `schemaVersion` at the root, then read the `observations` array. Each observation holds its metrics and an `areas` array. The observation fields are described in the [payload format](payload-format.md#3-observation).

## CSV

Read the first row as column headers. The first column is `schemaVersion`, and every data row contains `1` in that column. Each row represents one observation. The set of columns for custom areas depends on which area IDs appear within the selected dates.

- Global area metrics use unsuffixed column names such as `areaName` and `passBy`.
- Custom area metrics append the area ID, such as `areaName1` and `passBy1`. Match these columns by name when combining files.
- Missing areas have blank cells. A recorded zero is written as `0`.
- The dwell histogram has one numeric column per bucket, such as `dwellHistogramUnder5Seconds` and `dwellHistogram5To14Seconds`.

The export schema has its own version. The upload request's `schema` field and local storage schema versions use separate numbering. Older exports may lack `schemaVersion`.
