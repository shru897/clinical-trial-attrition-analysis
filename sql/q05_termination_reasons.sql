-- q05_termination_reasons.sql
-- Question: Why do trials stop, and how does the mix of reasons differ by phase?
-- CTE "stopped": terminated or suspended trials that have a stated reason.
-- Reason categories come from the keyword rules in notebook 02 (rule C-08).
-- Note: percentages are shares of stopped trials WITH a reason, not of all stopped trials.
WITH stopped AS (
    SELECT t.phase_std,
           r.reason_category
    FROM trials t
    JOIN termination_reasons r ON r.nct_id = t.nct_id
    WHERE t.status IN ('TERMINATED', 'SUSPENDED')
)
SELECT phase_std,
       reason_category,
       COUNT(*) AS stopped_trials,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY phase_std), 1) AS pct_of_phase_stops
FROM stopped
GROUP BY phase_std, reason_category
ORDER BY phase_std, stopped_trials DESC;
