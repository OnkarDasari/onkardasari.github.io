-- Business question: How do requirement priority, type, department,
-- geography, and cycle time vary?

-- Priority mix
SELECT
  priority,
  COUNT(*) AS requirement_count,
  SAFE_DIVIDE(COUNT(*), SUM(COUNT(*)) OVER ()) AS priority_share
FROM `i-matrix-512705-v3.Axis.fact_requirement`
GROUP BY priority
ORDER BY requirement_count DESC;

-- Rework rate by requirement type
SELECT
  t.requirement_type,
  COUNT(*) AS total_requirements,
  COUNTIF(r.rework_flag) AS reworked_requirements,
  SAFE_DIVIDE(COUNTIF(r.rework_flag), COUNT(*)) AS rework_rate
FROM `i-matrix-512705-v3.Axis.fact_requirement` AS r
LEFT JOIN `i-matrix-512705-v3.Axis.dim_requirement_type` AS t
  ON r.requirement_type_key = t.requirement_type_key
GROUP BY t.requirement_type
ORDER BY rework_rate DESC;

-- Average cycle time by department
SELECT
  d.department_name,
  COUNT(*) AS requirement_count,
  AVG(r.cycle_time_days) AS average_cycle_time_days
FROM `i-matrix-512705-v3.Axis.fact_requirement` AS r
LEFT JOIN `i-matrix-512705-v3.Axis.dim_department` AS d
  ON r.department_key = d.department_key
GROUP BY d.department_name
ORDER BY average_cycle_time_days DESC;

-- Requirement volume by state
SELECT
  s.state_name,
  s.region,
  COUNT(*) AS requirement_count
FROM `i-matrix-512705-v3.Axis.fact_requirement` AS r
LEFT JOIN `i-matrix-512705-v3.Axis.dim_state` AS s
  ON r.state_key = s.state_key
GROUP BY s.state_name, s.region
ORDER BY requirement_count DESC;
