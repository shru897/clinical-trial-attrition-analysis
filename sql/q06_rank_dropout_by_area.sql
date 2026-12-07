-- q06_rank_dropout_by_area.sql
-- Question: Which therapeutic areas have the highest average participant dropout rate?
-- CTE trial_area: one row per trial and area, so a trial with two conditions in the
--   same area is counted once.
-- CTE area_dropout: average dropout per area, only for areas with at least 20 trials
--   that posted participant flow. Small areas are excluded because an average of a few
--   trials is unreliable and could reach the top by chance.
-- CTE ranked: RANK() orders areas from highest to lowest average dropout (ties share a rank).
-- The 'Unmapped' area is left out. Dropout data exists only for trials with posted results.
WITH trial_area AS (
    SELECT DISTINCT nct_id, therapeutic_area
    FROM trial_conditions
    WHERE therapeutic_area <> 'Unmapped'
),
area_dropout AS (
    SELECT a.therapeutic_area,
           COUNT(*)                      AS trials_with_results,
           ROUND(AVG(p.dropout_rate), 4) AS avg_dropout_rate
    FROM participant_flow p
    JOIN trial_area a ON a.nct_id = p.nct_id
    GROUP BY a.therapeutic_area
    HAVING COUNT(*) >= 20
),
ranked AS (
    SELECT therapeutic_area,
           trials_with_results,
           avg_dropout_rate,
           RANK() OVER (ORDER BY avg_dropout_rate DESC) AS dropout_rank
    FROM area_dropout
)
SELECT *
FROM ranked
WHERE dropout_rank <= 10
ORDER BY dropout_rank;
