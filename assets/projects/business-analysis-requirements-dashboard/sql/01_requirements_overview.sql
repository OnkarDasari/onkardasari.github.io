-- Business question: What is the overall requirement volume, active workload,
-- rework rate, average cycle time, and lifecycle distribution?
-- Assumes one row per requirement_key in fact_requirement.

WITH requirement_base AS (
  SELECT
    r.requirement_key,
    s.status_name,
    r.rework_flag,
    r.cycle_time_days
  FROM `i-matrix-512705-v3.Axis.fact_requirement` AS r
  LEFT JOIN `i-matrix-512705-v3.Axis.dim_status` AS s
    ON r.status_key = s.status_key
)
SELECT
  COUNT(*) AS requirements_logged,
  COUNTIF(status_name IN (
    'New', 'In Discovery', 'In Analysis', 'In Review', 'On Hold'
  )) AS active_requirements,
  COUNTIF(rework_flag) AS rework_count,
  SAFE_DIVIDE(COUNTIF(rework_flag), COUNT(*)) AS rework_rate,
  AVG(cycle_time_days) AS average_cycle_time_days
FROM requirement_base;

-- Lifecycle distribution
SELECT
  s.status_name,
  COUNT(*) AS requirement_count,
  SAFE_DIVIDE(COUNT(*), SUM(COUNT(*)) OVER ()) AS share_of_requirements
FROM `i-matrix-512705-v3.Axis.fact_requirement` AS r
LEFT JOIN `i-matrix-512705-v3.Axis.dim_status` AS s
  ON r.status_key = s.status_key
GROUP BY s.status_name
ORDER BY requirement_count DESC;
