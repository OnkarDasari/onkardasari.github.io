# DAX measures

The measure expressions in this folder were extracted from the project's Power BI model using the supplied `dax_measures.csv` export.

## Files

- `all_measures.csv` — original export containing all 19 measure names and expressions.
- `requirements_kpis.md` — requirement volume, lifecycle, rework and cycle-time measures.
- `brd_review_kpis.md` — BRD version, approval, review-duration and change-request measures.
- `stakeholder_kpis.md` — interaction volume, duration and follow-up measures.

## Notes

- The measures evaluate in the current Power BI filter context.
- `Average BRD Review Days` explicitly filters BRD statuses to `Approved` and `Returned for Changes` and averages only nonblank review-cycle values using `SUM / COUNT`.
- Percentage measures use `DIVIDE(..., ..., 0)`, so they return zero when the denominator is zero.
