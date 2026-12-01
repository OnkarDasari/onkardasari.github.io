-- Business question: How many BRD versions are in each status,
-- how long do completed reviews take, and how much rework is recorded?
-- "Completed review" follows the DAX measure definition:
-- Approved or Returned for Changes, with non-NULL review_cycle_days.

SELECT
  document_status,
  COUNT(*) AS brd_versions,
  AVG(review_cycle_days) AS average_review_days,
  SUM(change_request_count) AS total_change_requests
FROM `i-matrix-512705-v3.Axis.fact_brd`
GROUP BY document_status
ORDER BY brd_versions DESC;

-- Average BRD review days using the same status filter as the DAX measure
SELECT
  SAFE_DIVIDE(
    SUM(review_cycle_days),
    COUNT(review_cycle_days)
  ) AS average_brd_review_days
FROM `i-matrix-512705-v3.Axis.fact_brd`
WHERE document_status IN ('Approved', 'Returned for Changes');

-- Review turnaround by department
SELECT
  d.department_name,
  COUNTIF(
    b.document_status IN ('Approved', 'Returned for Changes')
    AND b.review_cycle_days IS NOT NULL
  ) AS completed_review_versions,
  SAFE_DIVIDE(
    SUM(IF(
      b.document_status IN ('Approved', 'Returned for Changes'),
      b.review_cycle_days,
      NULL
    )),
    COUNTIF(
      b.document_status IN ('Approved', 'Returned for Changes')
      AND b.review_cycle_days IS NOT NULL
    )
  ) AS average_brd_review_days
FROM `i-matrix-512705-v3.Axis.fact_brd` AS b
LEFT JOIN `i-matrix-512705-v3.Axis.dim_department` AS d
  ON b.department_key = d.department_key
GROUP BY d.department_name
ORDER BY average_brd_review_days DESC;
