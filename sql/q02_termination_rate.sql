-- q02_termination_rate.sql
-- Question: What share of trials was terminated or suspended, overall and by phase?
-- Assumption: TERMINATED and SUSPENDED count as stopped (same definition as q04).
-- WITHDRAWN trials never enrolled participants, so they are reported separately.
WITH flagged AS (
    SELECT phase_std,
           CASE WHEN status IN ('TERMINATED', 'SUSPENDED') THEN 1 ELSE 0 END AS stopped,
           CASE WHEN status = 'WITHDRAWN' THEN 1 ELSE 0 END AS withdrawn
    FROM trials
)
SELECT phase_std,
       COUNT(*) AS trials,
       SUM(stopped) AS stopped_trials,
       ROUND(100.0 * SUM(stopped) / COUNT(*), 2) AS termination_rate_pct,
       SUM(withdrawn) AS withdrawn_trials
FROM flagged
GROUP BY phase_std
UNION ALL
SELECT 'ALL PHASES',
       COUNT(*),
       SUM(stopped),
       ROUND(100.0 * SUM(stopped) / COUNT(*), 2),
       SUM(withdrawn)
FROM flagged
ORDER BY phase_std;
