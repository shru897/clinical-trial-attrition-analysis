# Data Dictionary and Cleaning Log

Source: ClinicalTrials.gov API v2. Downloaded: 2026-12-03. Records pulled: 12000.

## C-01: Columns dropped (more than 40% null)

| Column | Null % |
|---|---|
| (none) | - |

## Columns over 40% null but kept

- why_stopped: Only filled for stopped trials; needed for C-08

## Tables and columns

### trials_clean

Grain: One row per trial (Phase 2, Phase 3 or Phase 2/3). Rows: 10,278.

| Column | Type | Null % | Description |
|---|---|---|---|
| nct_id | str | 0.0 | ClinicalTrials.gov registry ID (key that links all tables) |
| title | str | 0.0 | Brief title of the trial |
| status | str | 0.0 | Overall status as registered (for example COMPLETED, TERMINATED) |
| why_stopped | str | 87.0 | Free-text reason a trial was stopped; filled only for stopped trials |
| start_date | str | 0.0 | Start date as registered (YYYY-MM or YYYY-MM-DD) |
| primary_completion_date | str | 0.0 | Primary completion date as registered |
| completion_date | str | 0.9 | Completion date as registered |
| last_update_date | str | 0.0 | Date the record was last updated; used to keep the newest record when de-duplicating |
| phases | str | 0.0 | Phase text as registered, before standardizing |
| enrollment | float64 | 0.0 | Number of participants (actual or planned); medians fill missing values within the same phase |
| sponsor | str | 0.0 | Lead sponsor name |
| sponsor_class | str | 0.0 | Lead sponsor type (for example INDUSTRY, NIH, OTHER) |
| conditions | str | 0.0 | Conditions studied, separated by a vertical bar |
| intervention_types | str | 0.0 | Intervention types used in the trial (for example DRUG, BIOLOGICAL) |
| n_sites | int64 | 0.0 | Number of study locations listed |
| has_results | bool | 0.0 | True if results are posted on ClinicalTrials.gov |
| last_update_dt | str | 0.0 | Parsed last-update date |
| start_date_dt | str | 0.0 | Parsed start date; month-only dates treated as day 1 |
| primary_completion_date_dt | str | 0.0 | Parsed primary completion date; month-only dates treated as day 1 |
| completion_date_dt | str | 0.9 | Parsed completion date; month-only dates treated as day 1 |
| trial_duration_days | float64 | 0.0 | Completion date minus start date in days; values below 0 or above 20 years set to null, then imputed |
| enrollment_duration_days | float64 | 0.0 | Primary completion date minus start date in days; same validity and imputation rules |
| phase_std | str | 0.0 | Standardized phase: PHASE2, PHASE3 or PHASE2_3 |
| trial_duration_days_imputed | int64 | 0.0 | 1 if trial_duration_days was filled with the phase median; exclude from the t-test |
| enrollment_duration_days_imputed | int64 | 0.0 | 1 if enrollment_duration_days was filled with the phase median |
| enrollment_imputed | int64 | 0.0 | 1 if enrollment was filled with the phase median |

### trial_conditions

Grain: One row per trial and cleaned condition. Rows: 17,562.

| Column | Type | Null % | Description |
|---|---|---|---|
| nct_id | str | 0.0 | ClinicalTrials.gov registry ID (key that links all tables) |
| condition_clean | str | 0.0 | Condition in lower case with punctuation removed |
| therapeutic_area | str | 0.0 | Area assigned by keyword dictionary; first matching area wins; Unmapped if none match |

### sites

Grain: One row per trial site. Rows: 200,496.

| Column | Type | Null % | Description |
|---|---|---|---|
| nct_id | str | 0.0 | ClinicalTrials.gov registry ID (key that links all tables) |
| facility | str | 4.3 | Name of the study site |
| city | str | 0.0 | Site city |
| country | str | 0.0 | Site country |
| latitude | float64 | 2.6 | Site latitude |
| longitude | float64 | 2.6 | Site longitude |

### participant_flow

Grain: One row per trial with posted participant flow (results subset). Rows: 2,920.

| Column | Type | Null % | Description |
|---|---|---|---|
| nct_id | str | 0.0 | ClinicalTrials.gov registry ID (key that links all tables) |
| started | int64 | 0.0 | Participants who started, first period, summed across arms |
| completed | int64 | 0.0 | Participants who completed, last period, summed across arms |
| dropout_rate | float64 | 0.0 | 1 minus completed divided by started; kept only if between 0 and 1 |

### termination_reasons

Grain: One row per stopped trial with a stated reason. Rows: 1,340.

| Column | Type | Null % | Description |
|---|---|---|---|
| nct_id | str | 0.0 | ClinicalTrials.gov registry ID (key that links all tables) |
| why_stopped_raw | str | 0.0 | Free-text reason a trial was stopped, as registered |
| reason_category | str | 0.0 | Stop-reason group: Safety, Efficacy/Futility, Enrollment/Accrual, Funding, Business/Strategic or Other |
