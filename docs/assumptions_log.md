# Assumptions Log
# Assumptions Log

| Date | Assumption | Reason |
|---|---|---|
| 01-12-2026 | Filtered to Interventional studies, Phase 2 or 3, start date from 2010-01-01 | Matches the project scope; returned 95,804 trials |
| 01-12-2026 | Pulled the first ~12,000 records through the API (pages of 1,000) | PRD needs 10,000+ trials; leaves a buffer after cleaning |
| 01-12-2026 | Extracted all trial fields from the API's JSON instead of a separate CSV download plus a JSON detail pull | Single source keeps nct_id joins consistent; PRD's CSV step can be replaced by flattening |
| 01-12-2026 | Kept why_stopped despite >40% nulls | Only populated for stopped trials; required for rule C-08 |
| 01-12-2026 | Treated month-only dates (YYYY-MM) as day 1 | Rule C-02; count in notebook output |
| 01-12-2026 | Removed trials whose phase is not Phase 2, Phase 3 or Phase 2/3 (for example Phase 1/2) | Outside project scope; counts in cleaning summary |
| 01-12-2026 | Durations below 0 or above 20 years set to null before imputation | Rule C-03 |
| 01-12-2026 | Imputed missing duration and enrollment with the median within the same phase, flagged with *_imputed columns | Rule C-04; flagged rows are excluded from the t-test |
| 01-12-2026 | Therapeutic areas assigned by keyword dictionary; the first matching area wins (Oncology is checked first). Coverage: 90.4% of trials, 83.9% of conditions | Rule C-07, target 85% or more. I report trial-level coverage because the analysis is per trial. Healthy Volunteers/Pediatrics is a population group, not a disease area. |
| 03-12-2026 | Used SQLite (data/trials.db); dates stored as ISO text; the parsed dates replace the raw registry strings in the trials table | Needed for julianday(); PRD Section 6.4 schema |
| 07-12-2026 | Excluded the Unmapped therapeutic area from q04 (and q06 later); stopped = TERMINATED or SUSPENDED | Unmapped is not a disease area; consistent with q02 |
- A-09 (07-12-2026): SQLite is used for the Week 2 database because it needs no server and works with Python and DB Browser for SQLite.
- A-10 (07-12-2026): "Stopped" trials in q04 means status TERMINATED or SUSPENDED. Trials in the Unmapped therapeutic area (q04, q06) and rows with days_to_stop of 0 or less are excluded.
- A-11 (07-12-2026): q06 only ranks therapeutic areas with at least 20 trials that have posted participant flow, because averages over few trials are unreliable. Dropout data exists only for trials with posted results.
- A-12 (07-12-2026): q07 includes trials with planned future start dates (2027 onwards), so recent years may be incomplete or provisional.