-- Business question: How are stakeholder interactions distributed
-- by role, channel, and outcome?

-- Interactions by stakeholder role
SELECT
  sr.role_name,
  COUNT(*) AS total_interactions,
  AVG(i.duration_minutes) AS average_duration_minutes,
  COUNTIF(i.follow_up_required) AS follow_up_interactions,
  SAFE_DIVIDE(COUNTIF(i.follow_up_required), COUNT(*)) AS follow_up_rate
FROM `i-matrix-512705-v3.Axis.fact_interaction` AS i
LEFT JOIN `i-matrix-512705-v3.Axis.dim_stakeholder_role` AS sr
  ON i.stakeholder_role_key = sr.stakeholder_role_key
GROUP BY sr.role_name
ORDER BY total_interactions DESC;

-- Interactions by channel
SELECT
  c.channel_name,
  COUNT(*) AS total_interactions,
  AVG(i.duration_minutes) AS average_duration_minutes
FROM `i-matrix-512705-v3.Axis.fact_interaction` AS i
LEFT JOIN `i-matrix-512705-v3.Axis.dim_channel` AS c
  ON i.channel_key = c.channel_key
GROUP BY c.channel_name
ORDER BY total_interactions DESC;

-- Interaction outcomes
SELECT
  outcome,
  COUNT(*) AS interaction_count,
  SAFE_DIVIDE(COUNT(*), SUM(COUNT(*)) OVER ()) AS outcome_share
FROM `i-matrix-512705-v3.Axis.fact_interaction`
GROUP BY outcome
ORDER BY interaction_count DESC;

-- Overall stakeholder interaction KPIs
SELECT
  COUNT(*) AS total_interactions,
  COUNTIF(follow_up_required) AS follow_up_interactions,
  SAFE_DIVIDE(COUNTIF(follow_up_required), COUNT(*)) AS follow_up_rate,
  AVG(duration_minutes) AS average_interaction_minutes,
  SAFE_DIVIDE(SUM(duration_minutes), 60) AS total_interaction_hours
FROM `i-matrix-512705-v3.Axis.fact_interaction`;
