# BigQuery SQL analysis

## Before running

1. The scripts are preconfigured for project `i-matrix-512705-v3` and dataset `Axis`. Confirm the tables are present there before running.
2. Confirm that the tables are named exactly as shown in the CSV files and are loaded into that dataset.
3. Run each script in BigQuery.
4. Compare the results with the Power BI visuals using matching filters.
5. Update any query if your deployed BigQuery schema differs from the CSV column names.

## Scripts

| File | Purpose | SQL techniques |
|---|---|---|
| `01_requirements_overview.sql` | Requirement volume, active workload, rework and lifecycle | CTE, `COUNTIF`, joins, aggregation |
| `02_requirement_analysis.sql` | Priority, requirement type, department and state analysis | Joins, `GROUP BY`, window functions |
| `03_brd_review_analysis.sql` | BRD status, completed review duration and change requests | Conditional aggregation, `SAFE_DIVIDE`, joins |
| `04_stakeholder_interaction_analysis.sql` | Role, channel, outcome, duration and follow-up analysis | Joins, `COUNTIF`, aggregation |
| `05_department_performance.sql` | Department-level requirements and BRD performance | CTEs, joins, conditional aggregation |
| `06_monthly_trends.sql` | Monthly requirement and interaction trends | Date-dimension joins, time aggregation |
| `07_employee_and_stakeholder_analysis.sql` | Interaction activity by employee level and stakeholder role | Multi-table joins, grouping |
| `08_kpi_reconciliation.sql` | SQL equivalents for selected DAX KPIs | KPI calculations, `SAFE_DIVIDE`, `COUNTIF` |

## Important modelling notes

- The scripts use the supplied table and column names.
- Requirement status names come from `dim_status`.
- BRD review duration uses the DAX definition: only `Approved` and `Returned for Changes` records, excluding null review durations.
- `follow_up_required` and `rework_flag` are Boolean fields in the supplied CSVs.
- The scripts are intended for descriptive analysis of synthetic portfolio data.
