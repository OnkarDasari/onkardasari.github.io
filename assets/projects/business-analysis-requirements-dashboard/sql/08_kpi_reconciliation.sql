-- Purpose: Reconcile SQL calculations with selected Power BI DAX measures.
-- Compare results under the same report filters before treating them as equivalent.

-- Requirement KPIs
SELECT
  COUNT(*) AS requirements_logged,
  COUNTIF(s.status_name IN (
    'New', 'In Discovery', 'In Analysis', 'In Review', 'On Hold'
  )) AS active_requirements,
  COUNTIF(r.rework_flag) AS rework_count,
  SAFE_DIVIDE(COUNTIF(r.rework_flag), COUNT(*)) AS rework_rate,
  AVG(r.cycle_time_days) AS average_cycle_time_days,
  COUNTIF(s.status_name = 'Delivered') AS delivered_requirements,
  SAFE_DIVIDE(
    COUNTIF(s.status_name = 'Delivered'),
    COUNT(*)
  ) AS delivered_rate
FROM `i-matrix-512705-v3.Axis.fact_requirement` AS r
LEFT JOIN `i-matrix-512705-v3.Axis.dim_status` AS s
  ON r.status_key = s.status_key;

-- BRD review KPI: mirrors the Average BRD Review Days DAX status filter.
SELECT
  SAFE_DIVIDE(SUM(review_cycle_days), COUNT(review_cycle_days))
    AS average_brd_review_days
FROM `i-matrix-512705-v3.Axis.fact_brd`
WHERE document_status IN ('Approved', 'Returned for Changes');

-- Stakeholder KPIs
SELECT
  COUNT(*) AS stakeholder_interactions,
  COUNTIF(follow_up_required) AS follow_up_interactions,
  SAFE_DIVIDE(COUNTIF(follow_up_required), COUNT(*)) AS follow_up_rate,
  AVG(duration_minutes) AS average_interaction_minutes
FROM `i-matrix-512705-v3.Axis.fact_interaction`;
