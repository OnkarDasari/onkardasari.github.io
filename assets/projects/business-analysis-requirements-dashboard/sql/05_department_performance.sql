-- Business question: How do requirement and BRD metrics compare
-- across departments?

WITH requirement_metrics AS (
  SELECT
    department_key,
    COUNT(*) AS requirements_logged,
    AVG(cycle_time_days) AS average_cycle_time_days,
    SAFE_DIVIDE(COUNTIF(rework_flag), COUNT(*)) AS rework_rate
  FROM `i-matrix-512705-v3.Axis.fact_requirement`
  GROUP BY department_key
),
brd_metrics AS (
  SELECT
    department_key,
    COUNTIF(
      document_status IN ('Approved', 'Returned for Changes')
      AND review_cycle_days IS NOT NULL
    ) AS completed_brd_reviews,
    SAFE_DIVIDE(
      SUM(IF(
        document_status IN ('Approved', 'Returned for Changes'),
        review_cycle_days,
        NULL
      )),
      COUNTIF(
        document_status IN ('Approved', 'Returned for Changes')
        AND review_cycle_days IS NOT NULL
      )
    ) AS average_brd_review_days
  FROM `i-matrix-512705-v3.Axis.fact_brd`
  GROUP BY department_key
)
SELECT
  d.department_name,
  r.requirements_logged,
  r.average_cycle_time_days,
  r.rework_rate,
  b.completed_brd_reviews,
  b.average_brd_review_days
FROM `i-matrix-512705-v3.Axis.dim_department` AS d
LEFT JOIN requirement_metrics AS r
  USING (department_key)
LEFT JOIN brd_metrics AS b
  USING (department_key)
ORDER BY r.requirements_logged DESC;
