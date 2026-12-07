-- q03_median_enrollment_by_area.sql
-- Question: What is the median enrollment for each therapeutic area?
-- SQLite has no MEDIAN function, so rows are numbered inside each area and the
-- middle row (or the average of the two middle rows) is taken.
-- A trial with conditions in several areas counts once in each of those areas.
WITH area_trials AS (
    SELECT DISTINCT c.therapeutic_area, t.nct_id, t.enrollment
    FROM trials t
    JOIN trial_conditions c ON c.nct_id = t.nct_id
    WHERE c.therapeutic_area <> 'Unmapped'
      AND t.enrollment IS NOT NULL
),
ranked AS (
    SELECT therapeutic_area,
           enrollment,
           ROW_NUMBER() OVER (PARTITION BY therapeutic_area ORDER BY enrollment) AS rn,
           COUNT(*)     OVER (PARTITION BY therapeutic_area)                     AS n
    FROM area_trials
)
SELECT therapeutic_area,
       MAX(n) AS trials,
       ROUND(AVG(enrollment), 1) AS median_enrollment
FROM ranked
WHERE rn IN ((n + 1) / 2, (n + 2) / 2)
GROUP BY therapeutic_area
ORDER BY median_enrollment DESC;
