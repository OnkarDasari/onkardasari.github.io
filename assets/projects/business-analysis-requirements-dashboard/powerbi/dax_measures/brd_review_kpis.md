# Brd Review Kpis

These expressions are transcribed from the supplied `dax_measures.csv` export. The formulas below preserve the exported DAX logic.

## BRD Versions

Counts rows in fact_brd in the current filter context.

```dax
COUNTROWS (
    'fact_brd'
)
```

## Approved BRD Versions

Counts BRD rows where fact_brd[document_status] is Approved.

```dax
CALCULATE (
    [BRD Versions],
    'fact_brd'[document_status] = "Approved"
)
```

## Approved BRD Version Share

Divides Approved BRD Versions by BRD Versions; returns 0 when the denominator is zero.

```dax
DIVIDE (
    [Approved BRD Versions],
    [BRD Versions],
    0
)
```

## Returned BRD Versions

Counts BRD rows where fact_brd[document_status] is Returned for Changes.

```dax
CALCULATE (
    [BRD Versions],
    'fact_brd'[document_status] = "Returned for Changes"
)
```

## Average BRD Review Days

Filters fact_brd to Approved and Returned for Changes, then divides the sum of review_cycle_days by the count of nonblank review_cycle_days. This excludes other statuses and blank review durations.

```dax
CALCULATE(
    DIVIDE(
        SUM('fact_brd'[review_cycle_days]),
        COUNT('fact_brd'[review_cycle_days])
    ),
    'fact_brd'[document_status] IN {
        "Approved",
        "Returned for Changes"
    }
)
```

## BRD Change Requests

Sums fact_brd[change_request_count] in the current filter context.

```dax
SUM (
    'fact_brd'[change_request_count]
)
```
