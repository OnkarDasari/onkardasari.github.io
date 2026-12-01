# Methodology

## 1. Data preparation and modelling

The project uses a synthetically generated dataset organised into three central fact tables:

- `fact_requirement`
- `fact_brd`
- `fact_interaction`

These tables are supported by descriptive dimensions covering dates, departments, states, channels, employees, stakeholder roles, requirement types, employee levels, and requirement statuses.

The dimensional model enables analysis across multiple operational perspectives.

## 2. SQL analysis

Google BigQuery is used to execute analytical queries against the source tables.

The SQL scripts cover:

- Requirement volume, lifecycle distribution, and rework.
- Requirement priority and type analysis.
- Department-level cycle-time comparisons.
- BRD review turnaround and document status.
- Stakeholder interaction volume, channels, outcomes, and follow-ups.
- Monthly operational trends.
- KPI reconciliation with Power BI measures.

The repository contains recreated SQL scripts based on the supplied schema and model. They are not the original query history from the initial dashboard development.

## 3. KPI development

DAX measures are used to calculate operational indicators within Power BI.

The measures cover three analytical areas:

- Requirements: logged requirements, active requirements, rework rate, cycle time, and delivery rate.
- Stakeholder engagement: interaction volume, duration, and follow-up rate.
- BRD performance: document versions, approval share, returned versions, review turnaround, and change requests.

The exported DAX expressions are documented in the repository.

## 4. Dashboard development

The Power BI report is organised into three pages:

1. Business Analysis Overview.
2. Requirements Analysis.
3. Stakeholder & BRD Performance.

The report combines KPI cards, lifecycle distributions, comparisons, and time-based trends to support interactive exploration.

## 5. Analytical interpretation

The analysis focuses on identifying operational patterns, comparing performance across categories, and translating observations into potential process improvements.

Recommendations are framed as areas for further investigation rather than proven causal interventions.

## Limitations

- All data is synthetic and intended for portfolio demonstration.
- No real-world operational validation was performed.
- November 2026 represents a partial reporting period.
- SQL scripts were recreated from the available schema and should not be represented as the original development queries.
- Dashboard observations do not establish causality.