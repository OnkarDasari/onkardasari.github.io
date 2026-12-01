# Data model

## Fact tables

| Table | Visible fields / purpose |
|---|---|
| `fact_requirement` | Requirement activity, creation date key, cycle time, days to close, department, linked interaction, priority, requirement key and channel |
| `fact_brd` | BRD reference/version, change-request count, created date, department, document status, requirement, review-cycle days and state |
| `fact_interaction` | Channel, date, department, duration, employee, follow-up indicator, interaction key, outcome and source reference |

## Dimension tables

| Table | Purpose |
|---|---|
| `dim_date` | Calendar attributes and reporting periods |
| `dim_department` | Department attributes |
| `dim_state` | State and region attributes |
| `dim_channel` | Interaction channel names |
| `dim_employee` | Employee, department, level and state attributes |
| `dim_level` | Employee level names |
| `dim_stakeholder_role` | Stakeholder role names |
| `dim_requirement_type` | Requirement type names |
| `dim_status` | Status names |

## Fact table grain

| Fact table | Grain |
|---|---|
| `fact_requirement` | One record per requirement |
| `fact_brd` | One record per BRD version |
| `fact_interaction` | One record per stakeholder interaction |

These different grains allow the dashboard to analyse requirement-level activity, document review history, and stakeholder engagement separately.

The three fact tables should be aggregated independently when combining metrics across analytical areas to avoid accidental double-counting caused by one-to-many relationships.

> This summary is based on the visible Power BI model screenshot. Consult the PBIX file for the exact relationships, cardinalities, active/inactive relationships, and filter directions.
