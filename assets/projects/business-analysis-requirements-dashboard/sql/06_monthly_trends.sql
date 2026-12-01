-- Business question: How do requirements and stakeholder interactions
-- change over time? The date dimension includes a partial-month flag.

-- Monthly requirements
SELECT
  d.year_month,
  d.is_current_partial_month,
  COUNT(*) AS requirements_logged,
  AVG(r.cycle_time_days) AS average_cycle_time_days
FROM `i-matrix-512705-v3.Axis.fact_requirement` AS r
LEFT JOIN `i-matrix-512705-v3.Axis.dim_date` AS d
  ON r.created_date_key = d.date_key
GROUP BY d.year_month, d.is_current_partial_month
ORDER BY d.year_month;

-- Monthly stakeholder interactions
SELECT
  d.year_month,
  d.is_current_partial_month,
  COUNT(*) AS total_interactions,
  AVG(i.duration_minutes) AS average_duration_minutes,
  SAFE_DIVIDE(COUNTIF(i.follow_up_required), COUNT(*)) AS follow_up_rate
FROM `i-matrix-512705-v3.Axis.fact_interaction` AS i
LEFT JOIN `i-matrix-512705-v3.Axis.dim_date` AS d
  ON i.date_key = d.date_key
GROUP BY d.year_month, d.is_current_partial_month
ORDER BY d.year_month;
