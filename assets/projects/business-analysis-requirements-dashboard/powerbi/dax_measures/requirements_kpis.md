# Requirements Kpis

These expressions are transcribed from the supplied `dax_measures.csv` export. The formulas below preserve the exported DAX logic.

## Requirements Logged

Counts rows in fact_requirement. Represents the number of requirement records in the current filter context.

```dax
COUNTROWS ( 'fact_requirement' )
```

## Active Requirements

Counts requirements whose related dim_status[status_name] is New, In Discovery, In Analysis, In Review, or On Hold.

```dax
CALCULATE (
    [Requirements Logged],
    'dim_status'[status_name]
        IN {
            "New",
            "In Discovery",
            "In Analysis",
            "In Review",
            "On Hold"
        }
)
```

## Rework Count

Counts requirements where fact_requirement[rework_flag] is TRUE().

```dax
CALCULATE (
    [Requirements Logged],
    'fact_requirement'[rework_flag] = TRUE()
)
```

## Rework Rate

Divides Rework Count by Requirements Logged; returns 0 when the denominator is zero.

```dax
DIVIDE (
    [Rework Count],
    [Requirements Logged],
    0
)
```

## Average Cycle Time (Days)

Averages fact_requirement[cycle_time_days] in the current filter context.

```dax
AVERAGE (
    'fact_requirement'[cycle_time_days]
)
```

## Average Days to Close

Averages fact_requirement[days_to_close] in the current filter context.

```dax
AVERAGE (
    'fact_requirement'[days_to_close]
)
```

## Delivered Requirements

Counts requirements whose related dim_status[status_name] is Delivered.

```dax
CALCULATE (
    [Requirements Logged],
    'dim_status'[status_name] = "Delivered"
)
```

## Delivered Rate

Divides Delivered Requirements by Requirements Logged; returns 0 when the denominator is zero.

```dax
DIVIDE (
    [Delivered Requirements],
    [Requirements Logged],
    0
)
```
