# Assumptions Log
# Assumptions Log

| Date | Assumption | Reason |
|---|---|---|
| 01-12-2026 | Filtered to Interventional studies, Phase 2 or 3, start date from 2010-01-01 | Matches the project scope; returned 95,804 trials |
| 01-12-2026 | Pulled the first ~12,000 records through the API (pages of 1,000) | PRD needs 10,000+ trials; leaves a buffer after cleaning |
| 01-12-2026 | Extracted all trial fields from the API's JSON instead of a separate CSV download plus a JSON detail pull | Single source keeps nct_id joins consistent; PRD's CSV step can be replaced by flattening |
| 01-12-2026 | Kept why_stopped despite >40% nulls | Only populated for stopped trials; required for rule C-08 |