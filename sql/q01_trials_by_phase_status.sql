-- q01_trials_by_phase_status.sql
-- Question: How many trials are there for each phase and overall status,
-- and what share of its phase does each status represent?
SELECT phase_std,
       status,
       COUNT(*) AS trials,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY phase_std), 1) AS pct_of_phase
FROM trials
GROUP BY phase_std, status
ORDER BY phase_std, trials DESC;
