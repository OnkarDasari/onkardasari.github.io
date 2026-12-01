-- Business question: What does interaction activity look like
-- across employee levels and stakeholder roles?

SELECT
  e.synthetic_employee_id,
  l.level_name,
  sr.role_name,
  COUNT(*) AS interaction_count,
  AVG(i.duration_minutes) AS average_interaction_minutes,
  COUNTIF(i.follow_up_required) AS follow_up_count
FROM `i-matrix-512705-v3.Axis.fact_interaction` AS i
LEFT JOIN `i-matrix-512705-v3.Axis.dim_employee` AS e
  ON i.employee_key = e.employee_key
LEFT JOIN `i-matrix-512705-v3.Axis.dim_level` AS l
  ON e.level_key = l.level_key
LEFT JOIN `i-matrix-512705-v3.Axis.dim_stakeholder_role` AS sr
  ON i.stakeholder_role_key = sr.stakeholder_role_key
GROUP BY
  e.synthetic_employee_id,
  l.level_name,
  sr.role_name
ORDER BY interaction_count DESC;
