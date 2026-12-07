-- q04_time_to_termination.sql
-- Question: How long do terminated or suspended trials run before they stop,
-- by phase and therapeutic area?
-- CTE "stopped": one row per stopped trial and condition, with days from start to completion.
-- Assumptions: TERMINATED and SUSPENDED count as stopped; month-only dates were set to day 1
-- during cleaning; non-positive durations are ignored; the 'Unmapped' area is left out.
WITH stopped AS (
    SELECT t.nct_id,
           t.phase_std,
           c.therapeutic_area,
           julianday(t.completion_date) - julianday(t.start_date) AS days_to_stop
    FROM trials t
    JOIN trial_conditions c ON c.nct_id = t.nct_id
    WHERE t.status IN ('TERMINATED', 'SUSPENDED')
      AND t.start_date IS NOT NULL
      AND t.completion_date IS NOT NULL
      AND c.therapeutic_area <> 'Unmapped'
)
SELECT phase_std,
       therapeutic_area,
       COUNT(DISTINCT nct_id)      AS stopped_trials,
       ROUND(AVG(days_to_stop), 1) AS avg_days_to_termination
FROM stopped
WHERE days_to_stop > 0
GROUP BY phase_std, therapeutic_area
ORDER BY avg_days_to_termination;
