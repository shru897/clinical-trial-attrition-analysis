-- q07_running_starts_by_year.sql
-- Question: How many trials started each year, and what is the running total?
-- CTE starts: number of trials per start year.
-- SUM() OVER (ORDER BY start_year) adds each year to all earlier years.
-- Note: later years may be incomplete because trials are still being registered.
WITH starts AS (
    SELECT CAST(strftime('%Y', start_date) AS INTEGER) AS start_year,
           COUNT(*)                                    AS trials_started
    FROM trials
    WHERE start_date IS NOT NULL
    GROUP BY start_year
)
SELECT start_year,
       trials_started,
       SUM(trials_started) OVER (ORDER BY start_year) AS running_total
FROM starts
ORDER BY start_year;
