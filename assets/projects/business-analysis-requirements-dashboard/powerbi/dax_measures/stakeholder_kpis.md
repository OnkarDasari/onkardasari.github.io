# Stakeholder Kpis

These expressions are transcribed from the supplied `dax_measures.csv` export. The formulas below preserve the exported DAX logic.

## Stakeholder Interactions

Counts rows in fact_interaction in the current filter context.

```dax
COUNTROWS (
    'fact_interaction'
)
```

## Interaction Hours

Sums fact_interaction[duration_minutes] and divides by 60; returns 0 if the denominator is zero.

```dax
DIVIDE (
    SUM ( 'fact_interaction'[duration_minutes] ),
    60,
    0
)
```

## Average Interaction Minutes

Averages fact_interaction[duration_minutes] in the current filter context.

```dax
AVERAGE (
    'fact_interaction'[duration_minutes]
)
```

## Follow-up Interactions

Counts interaction rows where fact_interaction[follow_up_required] is TRUE().

```dax
CALCULATE (
    [Stakeholder Interactions],
    'fact_interaction'[follow_up_required] = TRUE()
)
```

## Follow-up Rate

Divides Follow-up Interactions by Stakeholder Interactions; returns 0 when the denominator is zero.

```dax
DIVIDE (
    [Follow-up Interactions],
    [Stakeholder Interactions],
    0
)
```
