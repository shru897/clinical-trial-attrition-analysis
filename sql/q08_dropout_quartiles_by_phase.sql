-- q08_dropout_quartiles_by_phase.sql
-- Question: How is the dropout rate distributed within each phase?
-- NTILE(4) splits the trials of each phase into four equal-sized groups ordered by
-- dropout rate. quartile 1 = lowest dropout, quartile 4 = highest.
-- The max_dropout of quartile 1 is roughly the 25th percentile, of quartile 2 the median,
-- and of quartile 3 the 75th percentile.
-- Only trials with posted participant flow are included.
WITH flow AS (
    SELECT t.phase_std,
           p.nct_id,
           p.dropout_rate,
           NTILE(4) OVER (PARTITION BY t.phase_std ORDER BY p.dropout_rate) AS quartile
    FROM participant_flow p
    JOIN trials t ON t.nct_id = p.nct_id
)
SELECT phase_std,
       quartile,
       COUNT(*)                    AS trials,
       ROUND(MIN(dropout_rate), 4) AS min_dropout,
       ROUND(MAX(dropout_rate), 4) AS max_dropout,
       ROUND(AVG(dropout_rate), 4) AS avg_dropout
FROM flow
GROUP BY phase_std, quartile
ORDER BY phase_std, quartile;
